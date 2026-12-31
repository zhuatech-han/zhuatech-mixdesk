<!-- 知华科技（上海如静知华信息科技有限公司） · https://www.zhuatech.cn/ · 商业授权微信 zhuatech / zhuatech2 -->
<script setup>
defineProps({ gate: { type: String, required: true } });
</script>
<template>
  <svg viewBox="0 0 100 100" aria-hidden="true">
    <rect
      width="100"
      height="100"
      :fill="{ A: '#e1effb', B: '#fdf0dc', C: '#dff3ef', D: '#e5ebf4' }[gate]"
    />
    <path
      fill="#fff"
      opacity=".9"
      d="M0 53V33L18 21V33L36 21V60H0M62 60V12L68 8H74L80 12V60M82 60V19L88 15H94L100 19V60"
    />
    <path fill="#415974" d="M0 78H100V100H0Z" />
    <path
      stroke="#c6d5e2"
      stroke-width="2"
      stroke-dasharray="14 7"
      d="M0 92H100"
    />
    <path fill="#263d56" d="M6 67H94V77H6Z" />
    <path fill="#e79a25" d="M66 39H83L96 56V70H65Z" />
    <path fill="#28465e" d="M71 43H80L89 56H71Z" />
    <path fill="#fff" d="M89 62H96V67H89Z" />
    <g v-if="gate !== 'D'">
      <path d="M8 67L12 40L30 67M30 67L58 55V67" fill="#849ab1" />
      <g transform="rotate(19 35 43)">
        <path fill="#fff" d="M8 34L26 23H47L62 38V53L46 62H23L8 53Z" />
        <path
          :fill="{ A: '#146bad', B: '#c75716', C: '#087b6e' }[gate]"
          d="M8 34L26 23H32L20 60L8 53ZM41 23H47L56 32L46 62H28ZM59 35L62 38V53L53 58Z"
        />
        <path
          opacity=".12"
          fill="#162d41"
          d="M8 45Q29 60 62 46V53L46 62H23L8 53Z"
        />
      </g>
      <path d="M3 23H17L13 34H7Z" fill="#526c84" />
    </g>
    <g v-else>
      <g v-for="y in [28, 42, 56]" :key="y">
        <rect x="7" :y="y" width="53" height="11" fill="#8299b2" />
        <path :d="'M9 ' + (y + 2) + 'h49'" stroke="#c8d7e6" stroke-width="3" />
      </g>
      <path stroke="#a54f1a" stroke-width="4" d="M18 27V67M49 27V67" />
    </g>
    <g v-for="x in [17, 35, 78]" :key="x">
      <circle :cx="x" cy="76" r="8.5" fill="#172f46" />
      <circle :cx="x" cy="76" r="4" fill="#becddb" />
    </g>
  </svg>
</template>
