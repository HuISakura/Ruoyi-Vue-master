<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="所属区域" prop="areaId">
        <el-input
          v-model="queryParams.areaId"
          placeholder="请输入所属区域ID"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="车位编号" prop="spaceNo">
        <el-input
          v-model="queryParams.spaceNo"
          placeholder="请输入车位编号"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="车位状态" prop="spaceStatus">
        <el-select v-model="queryParams.spaceStatus" placeholder="请选择车位状态" clearable>
          <el-option
            v-for="dict in park_space_status"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="Plus"
          @click="handleAdd"
          v-hasPermi="['parking:space:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['parking:space:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['parking:space:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['parking:space:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="spaceList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="车位ID" align="center" prop="spaceId" />
      <el-table-column label="所属区域ID" align="center" prop="areaId" />
      <el-table-column label="车位编号(如A-001)" align="center" prop="spaceNo" />
      <el-table-column label="车位类型" align="center" prop="spaceType" />
      <el-table-column label="车位状态" align="center" prop="spaceStatus">
        <template #default="scope">
          <dict-tag :options="park_space_status" :value="scope.row.spaceStatus"/>
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['parking:space:edit']">修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['parking:space:remove']">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
    
    <pagination
      v-show="total>0"
      :total="total"
      v-model:page="queryParams.pageNum"
      v-model:limit="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 添加或修改车位管理对话框 -->
    <el-dialog :title="title" v-model="open" width="500px" append-to-body>
      <el-form ref="spaceRef" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="所属区域ID" prop="areaId">
          <el-input v-model="form.areaId" placeholder="请输入所属区域ID" />
        </el-form-item>
        <el-form-item label="车位编号(如A-001)" prop="spaceNo">
          <el-input v-model="form.spaceNo" placeholder="请输入车位编号(如A-001)" />
        </el-form-item>
        <el-form-item label="车位状态" prop="spaceStatus">
          <el-radio-group v-model="form.spaceStatus">
            <el-radio
              v-for="dict in park_space_status"
              :key="dict.value"
              :label="dict.value"
            >{{dict.label}}</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="删除标志" prop="delFlag">
          <el-input v-model="form.delFlag" placeholder="请输入删除标志" />
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" placeholder="请输入内容" />
        </el-form-item>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitForm">确 定</el-button>
          <el-button @click="cancel">取 消</el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup name="Space">
import { listSpace, getSpace, delSpace, addSpace, updateSpace } from "@/api/parking/space"

const { proxy } = getCurrentInstance()
const { park_space_status } = proxy.useDict('park_space_status')

const spaceList = ref([])
const open = ref(false)
const loading = ref(true)
const showSearch = ref(true)
const ids = ref([])
const single = ref(true)
const multiple = ref(true)
const total = ref(0)
const title = ref("")

const data = reactive({
  form: {},
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    areaId: null,
    spaceNo: null,
    spaceType: null,
    spaceStatus: null,
  },
  rules: {
    areaId: [
      { required: true, message: "所属区域ID不能为空", trigger: "blur" }
    ],
    spaceNo: [
      { required: true, message: "车位编号(如A-001)不能为空", trigger: "blur" }
    ],
  }
})

const { queryParams, form, rules } = toRefs(data)

/** 查询车位管理列表 */
function getList() {
  loading.value = true
  listSpace(queryParams.value).then(response => {
    spaceList.value = response.rows
    total.value = response.total
    loading.value = false
  })
}

// 取消按钮
function cancel() {
  open.value = false
  reset()
}

// 表单重置
function reset() {
  form.value = {
    spaceId: null,
    areaId: null,
    spaceNo: null,
    spaceType: null,
    spaceStatus: null,
    delFlag: null,
    createBy: null,
    createTime: null,
    updateBy: null,
    updateTime: null,
    remark: null
  }
  proxy.resetForm("spaceRef")
}

/** 搜索按钮操作 */
function handleQuery() {
  queryParams.value.pageNum = 1
  getList()
}

/** 重置按钮操作 */
function resetQuery() {
  proxy.resetForm("queryRef")
  handleQuery()
}

// 多选框选中数据
function handleSelectionChange(selection) {
  ids.value = selection.map(item => item.spaceId)
  single.value = selection.length != 1
  multiple.value = !selection.length
}

/** 新增按钮操作 */
function handleAdd() {
  reset()
  open.value = true
  title.value = "添加车位管理"
}

/** 修改按钮操作 */
function handleUpdate(row) {
  reset()
  const _spaceId = row.spaceId || ids.value
  getSpace(_spaceId).then(response => {
    form.value = response.data
    open.value = true
    title.value = "修改车位管理"
  })
}

/** 提交按钮 */
function submitForm() {
  proxy.$refs["spaceRef"].validate(valid => {
    if (valid) {
      if (form.value.spaceId != null) {
        updateSpace(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功")
          open.value = false
          getList()
        })
      } else {
        addSpace(form.value).then(response => {
          proxy.$modal.msgSuccess("新增成功")
          open.value = false
          getList()
        })
      }
    }
  })
}

/** 删除按钮操作 */
function handleDelete(row) {
  const _spaceIds = row.spaceId || ids.value
  proxy.$modal.confirm('是否确认删除车位管理编号为"' + _spaceIds + '"的数据项？').then(function() {
    return delSpace(_spaceIds)
  }).then(() => {
    getList()
    proxy.$modal.msgSuccess("删除成功")
  }).catch(() => {})
}

/** 导出按钮操作 */
function handleExport() {
  proxy.download('parking/space/export', {
    ...queryParams.value
  }, `space_${new Date().getTime()}.xlsx`)
}

getList()
</script>
