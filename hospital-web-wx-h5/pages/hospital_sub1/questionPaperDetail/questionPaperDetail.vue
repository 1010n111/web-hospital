<template>
  <view class="questionPaperDetailPage">
    <template v-if="detail">
      <view class="title">{{ detail.title }}</view>
      <!-- <view class="subTitle">{{detail.title}}</view> -->
      <template v-if="!hasAnswer">
        <view class="content">
          <view class="itemWrapper" v-for="i in detail.detailItems" :key="i.id">
            <view class="des">{{ i.itemName }}</view>
            <view class="valWrapper">
              <template v-if="i.itemType === 'radio'">
                <u-radio-group
                  @change="radioGroupChange(i, $event)"
                  :wrap="true"
                >
                  <u-radio
                    v-for="opt in i.detailItemOptions"
                    :key="opt.value"
                    :name="opt.value"
                  >
                    {{ opt.label }}
                  </u-radio>
                </u-radio-group>
              </template>
              <template v-else-if="i.itemType === 'checkbox'">
                <u-checkbox-group
                  :wrap="true"
                  @change="checkboxGroupChange(i, $event)"
                >
                  <u-checkbox
                    v-for="opt in i.detailItemOptions"
                    :key="opt.value"
                    :name="opt.value"
                    v-model="opt.checked"
                  >
                    {{ opt.label }}
                  </u-checkbox>
                </u-checkbox-group>
              </template>
              <template v-else-if="i.itemType === 'textarea'">
                <u-input
                  @input="textChange(i, $event)"
                  type="textarea"
                  :border="true"
                  :height="120"
                  :auto-height="true"
                />
              </template>
              <template v-else-if="i.itemType === 'date'">
                <view class="dateIpt" @click="dateShowClick(i)">
                  {{ values['item_' + i.id] || '选择日期' }}
                </view>
                <u-picker
                  v-if="values['item_' + i.id + '_dateShow']"
                  @confirm="dateConfirm(i, $event)"
                  mode="time"
                  v-model="dateShow"
                  :params="dateParams"
                ></u-picker>
              </template>
            </view>
          </view>

          <!-- <view class="itemWrapper">
						<view class="des">2. 这里是题目的内容这里是题目的内容这里是题目的内容这里是题目的内容这里是题目的内容</view>
						<view class="valWrapper">
							<u-checkbox-group :wrap="true">
								<u-checkbox 
									v-model="item.checked" 
									v-for="(item) in checkList" :key="item.value" 
									:name="item.value"
									>
									{{item.name}}
								</u-checkbox>
							</u-checkbox-group>
						</view>
					</view>
					
					<view class="itemWrapper">
						<view class="des">3. 这里是题目的内容这里是题目的内容这里是题目的内容这里是题目的内容这里是题目的内容</view>
						<view class="valWrapper">
							<u-input v-model="textValue" type="text" :border="true" />
						</view>
					</view>
					
					<view class="itemWrapper">
						<view class="des">4. 这里是题目的内容这里是题目的内容这里是题目的内容这里是题目的内容这里是题目的内容</view>
						<view class="valWrapper">
							<u-input v-model="textareaValue" type="textarea" :border="true" :height="120" :auto-height="true" />
						</view>
					</view> -->
        </view>
        <view class="submitBtn" @click="submit">提交答卷</view>
      </template>
      <view class="loadingWrapper" v-else> 您已提交问卷，感谢您的支持！ </view>
    </template>
    <view class="loadingWrapper" v-else> 问卷加载中... </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      id: null,
      detail: null,
      dateShow: true,
      dateParams: {
        year: true,
        month: true,
        day: true,
        hour: false,
        minute: false,
        second: false,
      },
      values: {},
      hasAnswer: false,
    };
  },
  onLoad(options) {
    let { id } = options || {};
    this.id = id;

    this.fetchData();
  },
  methods: {
    dateShowClick(item) {
      let keyName = 'item_' + item.id + '_dateShow';
      this.values[keyName] = !this.values[keyName];

      this.values = { ...this.values };
      this.dateShow = true;
    },
    textChange(item, e) {
      let keyName = 'item_' + item.id;
      this.values[keyName] = e;
    },
    checkboxGroupChange(item, e) {
      let keyName = 'item_' + item.id;
      this.values[keyName] = e;
    },
    radioGroupChange(item, e) {
      let keyName = 'item_' + item.id;
      this.values[keyName] = e;
    },
    dateConfirm(item, e) {
      let keyName = 'item_' + item.id;
      let { year, day, month } = e;
      this.values[keyName] = `${year}-${month}-${day}`;

      let keyName2 = 'item_' + item.id + '_dateShow';
      this.values[keyName2] = !this.values[keyName2];
    },
    fetchData() {
      this.$u.api.questionnaireDetail({ id: this.id }).then((res) => {
        if (res && res.succeed) {
          this.detail = res.data;
          this.hasAnswer = res.data.hasAnswer;

          // 初始化相关data字段
          if (this.detail) {
            this.detail.detailItems.forEach((i) => {
              let keyName = 'item_' + i.id;
              this.values[keyName] = null;
              if (i.itemType === 'radio') {
                this.values[keyName] = null;
              }
              if (i.itemType === 'checkbox') {
                this.values[keyName] = null;
                if (i.detailItemOptions && i.detailItemOptions.length > 0) {
                  i.detailItemOptions = i.detailItemOptions.map((cItem) => ({
                    ...cItem,
                    checked: false,
                  }));
                }
              }
              // if (i.detailItemOptions && i.detailItemOptions.length > 0) {
              // 	if (i.itemType === 'radio') {
              // 		this.values[keyName] = i.detailItemOptions[0].value
              // 	}
              // }
              if (i.itemType === 'date') {
                this.values[keyName + '_dateShow'] = false;
              }
            });
          }
        }
      });
    },
    submit() {
      let hasError = false;
      let items = [];
      this.detail.detailItems.forEach((i) => {
        let { itemName, itemType, id } = i;
        let valueKey = 'item_' + i.id;
        let value = this.values[valueKey];

        if (!value) {
          hasError = true;
        }
        let realValue = value;
        if (itemType === 'radio') {
          let valueIndex = i.detailItemOptions.findIndex(
            (opt) => opt.value === value,
          );
          if (valueIndex !== -1) {
            realValue = i.detailItemOptions[valueIndex].label;
          }
        }
        if (itemType === 'checkbox' && value) {
          realValue = value
            .map((optValue) => {
              let valueIndex = i.detailItemOptions.findIndex(
                (opt) => opt.value === optValue,
              );
              if (valueIndex !== -1) {
                return i.detailItemOptions[valueIndex].label;
              }
              return '';
            })
            .join(',');
        }
        items.push({
          itemId: id,
          itemName: itemName,
          itemAnswer: realValue,
        });
      });
      if (hasError) {
        uni.showModal({
          title: '提示',
          content: '有题目未作答，请完善！',
          showCancel: false,
          success() {},
        });
        return;
      }
      this.$u.api
        .questionnaireAnswer({
          questionnaireId: this.id,
          answerItems: items,
        })
        .then((res) => {
          if (res && res.succeed) {
            uni.showModal({
              title: '提示',
              content: '提交完成，感谢你的支持！',
              showCancel: false,
              success() {},
            });
            this.fetchData();
          }
        });
    },
  },
};
</script>

<style lang="stylus">
.questionPaperDetailPage
	background-color: #fff;
	padding-bottom: 140rpx;
	position: relative;
	.dateIpt
		width: 100%;
		height: 74rpx;
		line-height: 72rpx;
		border: solid 1rpx #ddd;
		border-radius: 4rpx;
		padding: 0 20rpx;
	.loadingWrapper
		text-align: center;
		height: 750rpx;
		line-height: 750rpx;
	.submitBtn
		width: 100%;
		text-align: center;
		background-color: #3b71e8;
		color: #fff;
		font-size: 14PX;
		font-weight: bold;
		line-height: 110rpx;
		position: fixed;
		bottom: 0;
		box-shadow: 0 0 16rpx 1rpx rgba(0, 0, 0, 0.2);
	.title
		font-size: 16PX;
		font-weight: bold;
		padding: 32rpx;
		text-align: center;
	.subTitle
		font-size: 14PX;
		margin-bottom: 32rpx;
		padding: 0 32rpx;
	.itemWrapper
		padding: 32rpx;
		font-size: 14PX;
		border-bottom: solid 1px #ddd;
		.des
			margin-bottom: 16rpx;
</style>
