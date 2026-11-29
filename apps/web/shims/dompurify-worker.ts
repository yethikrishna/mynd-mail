// Mynd adaptation: Workers have no DOM, so DOMPurify runs on a linkedom window.
import createDOMPurify from "dompurify";
import { parseHTML } from "linkedom";

const { window } = parseHTML("<!doctype html><html><head></head><body></body></html>");
const purify = createDOMPurify(window as unknown as Window & typeof globalThis);
export default purify;
