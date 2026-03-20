<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="发放目标车牌号" prop="plateNumber">
        <el-input
          v-model="queryParams.plateNumber"
          placeholder="请输入发放目标车牌号"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="类型" prop="couponType">
        <el-select v-model="queryParams.couponType" placeholder="请选择类型" clearable>
          <el-option
            v-for="dict in park_coupon_type"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="抵扣值(根据类型代表金额或小时数)" prop="deductValue">
        <el-input
          v-model="queryParams.deductValue"
          placeholder="请输入抵扣值(根据类型代表金额或小时数)"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="使用状态" prop="isUsed">
        <el-input
          v-model="queryParams.isUsed"
          placeholder="请输入使用状态"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="有效期至" prop="validEndTime">
        <el-date-picker clearable
          v-model="queryParams.validEndTime"
          type="date"
          value-format="YYYY-MM-DD"
          placeholder="请选择有效期至">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="使用/核销时间" prop="usedTime">
        <el-date-picker clearable
          v-model="queryParams.usedTime"
          type="date"
          value-format="YYYY-MM-DD"
          placeholder="请选择使用/核销时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="核销关联的停车订单ID" prop="orderId">
        <el-input
          v-model="queryParams.orderId"
          placeholder="请输入核销关联的停车订单ID"
          clearable
          @keyup.enter="handleQuery"
        />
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
          v-hasPermi="['parking:coupon:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['parking:coupon:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['parking:coupon:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['parking:coupon:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="couponList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="优惠券ID" align="center" prop="couponId" />
      <el-table-column label="发放目标车牌号" align="center" prop="plateNumber" />
      <el-table-column label="类型" align="center" prop="couponType">
        <template #default="scope">
          <dict-tag :options="park_coupon_type" :value="scope.row.couponType"/>
        </template>
      </el-table-column>
      <el-table-column label="抵扣值(根据类型代表金额或小时数)" align="center" prop="deductValue" />
      <el-table-column label="使用状态" align="center" prop="isUsed" />
      <el-table-column label="有效期至" align="center" prop="validEndTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.validEndTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="使用/核销时间" align="center" prop="usedTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.usedTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="核销关联的停车订单ID" align="center" prop="orderId" />
      <el-table-column label="备注(如:海底捞消费满200赠送)" align="center" prop="remark" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['parking:coupon:edit']">修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['parking:coupon:remove']">删除</el-button>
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

    <!-- 添加或修改停车优惠券对话框 -->
    <el-dialog :title="title" v-model="open" width="500px" append-to-body>
      <el-form ref="couponRef" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="发放目标车牌号" prop="plateNumber">
          <el-input v-model="form.plateNumber" placeholder="请输入发放目标车牌号" />
        </el-form-item>
        <el-form-item label="类型" prop="couponType">
          <el-select v-model="form.couponType" placeholder="请选择类型">
            <el-option
              v-for="dict in park_coupon_type"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="抵扣值(根据类型代表金额或小时数)" prop="deductValue">
          <el-input v-model="form.deductValue" placeholder="请输入抵扣值(根据类型代表金额或小时数)" />
        </el-form-item>
        <el-form-item label="使用状态" prop="isUsed">
          <el-input v-model="form.isUsed" placeholder="请输入使用状态" />
        </el-form-item>
        <el-form-item label="有效期至" prop="validEndTime">
          <el-date-picker clearable
            v-model="form.validEndTime"
            type="date"
            value-format="YYYY-MM-DD"
            placeholder="请选择有效期至">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="使用/核销时间" prop="usedTime">
          <el-date-picker clearable
            v-model="form.usedTime"
            type="date"
            value-format="YYYY-MM-DD"
            placeholder="请选择使用/核销时间">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="核销关联的停车订单ID" prop="orderId">
          <el-input v-model="form.orderId" placeholder="请输入核销关联的停车订单ID" />
        </el-form-item>
        <el-form-item label="备注(如:海底捞消费满200赠送)" prop="remark">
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

<script setup name="Coupon">
import { listCoupon, getCoupon, delCoupon, addCoupon, updateCoupon } from "@/api/parking/coupon"

const { proxy } = getCurrentInstance()
const { park_coupon_type } = proxy.useDict('park_coupon_type')

const couponList = ref([])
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
    plateNumber: null,
    couponType: null,
    deductValue: null,
    isUsed: null,
    validEndTime: null,
    usedTime: null,
    orderId: null,
  },
  rules: {
    plateNumber: [
      { required: true, message: "发放目标车牌号不能为空", trigger: "blur" }
    ],
    couponType: [
      { required: true, message: "类型不能为空", trigger: "change" }
    ],
    deductValue: [
      { required: true, message: "抵扣值(根据类型代表金额或小时数)不能为空", trigger: "blur" }
    ],
    validEndTime: [
      { required: true, message: "有效期至不能为空", trigger: "blur" }
    ],
  }
})

const { queryParams, form, rules } = toRefs(data)

/** 查询停车优惠券列表 */
function getList() {
  loading.value = true
  listCoupon(queryParams.value).then(response => {
    couponList.value = response.rows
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
    couponId: null,
    plateNumber: null,
    couponType: null,
    deductValue: null,
    isUsed: null,
    validEndTime: null,
    usedTime: null,
    orderId: null,
    createBy: null,
    createTime: null,
    remark: null
  }
  proxy.resetForm("couponRef")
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
  ids.value = selection.map(item => item.couponId)
  single.value = selection.length != 1
  multiple.value = !selection.length
}

/** 新增按钮操作 */
function handleAdd() {
  reset()
  open.value = true
  title.value = "添加停车优惠券"
}

/** 修改按钮操作 */
function handleUpdate(row) {
  reset()
  const _couponId = row.couponId || ids.value
  getCoupon(_couponId).then(response => {
    form.value = response.data
    open.value = true
    title.value = "修改停车优惠券"
  })
}

/** 提交按钮 */
function submitForm() {
  proxy.$refs["couponRef"].validate(valid => {
    if (valid) {
      if (form.value.couponId != null) {
        updateCoupon(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功")
          open.value = false
          getList()
        })
      } else {
        addCoupon(form.value).then(response => {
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
  const _couponIds = row.couponId || ids.value
  proxy.$modal.confirm('是否确认删除停车优惠券编号为"' + _couponIds + '"的数据项？').then(function() {
    return delCoupon(_couponIds)
  }).then(() => {
    getList()
    proxy.$modal.msgSuccess("删除成功")
  }).catch(() => {})
}

/** 导出按钮操作 */
function handleExport() {
  proxy.download('parking/coupon/export', {
    ...queryParams.value
  }, `coupon_${new Date().getTime()}.xlsx`)
}

getList()
</script>
