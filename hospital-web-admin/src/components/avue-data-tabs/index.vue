<template>
  <div class="avue-data-tabs">
    <el-row :span="24">
      <el-col :md="span"
              :xs="24"
              :sm="12"
              v-for="(item,index) in data"
              :key="index">
        <div class="item"
             :style="{background:item.color}">
          <a :href="item.href?item.href:'javascript:void(0);'"
             @click="item.click?item.click(item):''"
             :target="item.target">
            <div class="item-header">
              <p>{{item.title}}</p>
              <span>{{item.subtitle}}</span>
            </div>
            <div class="item-body">
              <h2>{{item.count}}</h2>
            </div>
            <div class="item-footer">
              <span>{{item.allcount}}</span>

              <p>{{item.text}} </p>
            </div>
            <p class="item-tip">{{item.key}}</p>
          </a>
        </div>
      </el-col>
    </el-row>
  </div>
</template>

<script>

  export default {
    name: "data-tabs",
    data () {
      return {};
    },
    computed: {
      animation () {
        return this.option.animation
      },
      decimals () {
        return this.option.decimals || 0
      },
      span () {
        return this.option.span || 8;
      },
      data () {
        return this.option.data || [];
      }
    },
    props: {
      option: {
        type: Object,
        default: () => { }
      }
    }
  };
</script>

<style>
  .avue-data-tabs .item {
    position: relative;
    margin: 15px;
    padding: 12px;
    height: 160px;
    border-radius: 4px;
    -webkit-box-sizing: border-box;
    box-sizing: border-box;
    overflow: hidden;
    color: #fff
  }

  .avue-data-tabs .item a {
    color: #fff
  }

  .avue-data-tabs .item-header {
    position: relative
  }

  .avue-data-tabs .item-header > p {
    color: #fff;
    margin: 0;
    font-size: 20px
  }

  .avue-data-tabs .item-header > span {
    position: absolute;
    right: 0;
    top: 0;
    padding: 2px 8px;
    border-radius: 4px;
    font-size: 12px;
    background: rgba(255, 255, 255, .3)
  }

  .avue-data-tabs .item-body .h2 {
    color: #fff;
    margin: 0;
    font-size: 32px;
    line-height: 60px;
    font-weight: 700
  }

  .avue-data-tabs .item-footer {
    padding-top: 8px;
    line-height: 20px
  }

  .avue-data-tabs .item-footer  > span {
    font-size: 20px;
    font-weight: bold;
  }

  .avue-data-tabs .item-footer > p {
    color: #fff;
    margin: 0;
    font-size: 15px;
  }

  .avue-data-tabs .item-tip {
    display: -webkit-box;
    display: -ms-flexbox;
    display: flex;
    -webkit-box-align: center;
    -ms-flex-align: center;
    align-items: center;
    -webkit-box-pack: center;
    -ms-flex-pack: center;
    justify-content: center;
    position: absolute;
    width: 80px;
    height: 80px;
    bottom: 10px;
    right: 10px;
    border: 2px solid #fff;
    border-radius: 100%;
    font-size: 48px;
    -webkit-transform: rotate(-40deg);
    transform: rotate(-40deg);
    opacity: .1
  }
</style>
