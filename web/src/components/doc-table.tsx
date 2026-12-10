/** 原文里的表格（全语料文件的 tables） */
export function DocTable({ rows, caption }: { rows: string[][]; caption?: string }) {
  const [head, ...body] = rows
  return (
    <div className="my-3 overflow-x-auto">
      <table className="w-full border-collapse font-sans text-[0.875rem] leading-relaxed">
        {caption && <caption className="pb-1.5 text-left text-sm text-ink-3">{caption}</caption>}
        <thead>
          <tr>
            {head.map((c, j) => (
              <th key={j} className="border border-rule bg-paper-2 px-2.5 py-1.5 text-left font-semibold whitespace-pre-line text-ink">
                {c}
              </th>
            ))}
          </tr>
        </thead>
        <tbody>
          {body.map((r, i) => (
            <tr key={i}>
              {r.map((c, j) => (
                <td key={j} className="border border-rule px-2.5 py-1.5 align-top whitespace-pre-line text-ink-2">
                  {c}
                </td>
              ))}
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  )
}

