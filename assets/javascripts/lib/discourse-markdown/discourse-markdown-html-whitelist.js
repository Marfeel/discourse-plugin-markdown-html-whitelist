const ALLOWED_FORM_ACTIONS = ["https://hub.marfeel.com/signup"];

const isAllowedFormAction = (tag, name, value) =>
  tag === "form" && name === "action" && ALLOWED_FORM_ACTIONS.includes(value);

export function setup(helper) {
  helper.allowList([
    "span.chcklst-stroked",
    "span.chcklst-box fa fa-square-o",
    "span.chcklst-box fa fa-square",
    "span.chcklst-box fa fa-minus-square-o",
    "span.chcklst-box checked fa fa-check-square",
    "span.chcklst-box checked fa fa-check-square-o",
    "select",
    "select[name]",
    "option",
    "option[value]",
    "form",
    "submit",
    "button[type]",
    "form[method=GET]",
    "input[type]",
    "input[min]",
    "input[max]",
    "input[step]",
    "input[value]",
    "input[id]",
    "input[checked]",
    "input[name]",
    "label[for]",
    "output[for]",
    "output[id]",
    "summary",
    "summary[id]",
  ]);

  helper.allowList({ custom: isAllowedFormAction });
}
