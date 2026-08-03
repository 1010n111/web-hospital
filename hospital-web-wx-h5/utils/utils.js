/**
 * 日期格式化
 */
export const formatDate = (date, hhmmss) => {
	var d = new Date(date),
		month = '' + (d.getMonth() + 1),
		day = '' + d.getDate(),
		year = d.getFullYear(),
		hours = '' + d.getHours(),
		minutes = '' + d.getMinutes(),
		seconds = '' + d.getSeconds();

	if (month.length < 2) month = '0' + month;
	if (day.length < 2) day = '0' + day;

	if (hours.length < 2) hours = '0' + hours;
	if (minutes.length < 2) minutes = '0' + minutes;
	if (seconds.length < 2) seconds = '0' + seconds;

	if (hhmmss) {
		return (
			[year, month, day].join('-') + ' ' + [hours, minutes, seconds].join(':')
		);
	} else {
		return [year, month, day].join('-');
	}
}
/**
 * 防抖
 */
export const debounce = (func, wait, immediate) => {
		var timeout;
		return function() {
			var context = this;
			var args = arguments;
			var later = function() {
				timeout = null;
				if (!immediate) func.apply(context, args);
			};
			var callNow = immediate && !timeout;
			clearTimeout(timeout);
			timeout = setTimeout(later, wait);
			if (callNow) func.apply(context, args);
		};
	}