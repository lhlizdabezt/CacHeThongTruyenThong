// Communication Systems – Comprehensive Final Examination Study Guide
// Lương Hải Long · 24DTV_DKD2
// Typst 0.15.1 · Times New Roman · Cambria Math
// Các hình kỹ thuật được vẽ bằng Typst. Giữ nguyên tám ảnh chụp đi kèm khi biên dịch.

// Kiểu trình bày và các thành phần dùng chung

#let ink = rgb("#131922")
#let blue = rgb("#143d61")
#let linecolor = rgb("#95a6b5")
#let tint = rgb("#edf3f7")
#let plain(body) = {
  set par(
    first-line-indent: 0pt,
    justify: false,
    leading: 0.36em,
    spacing: 0.52em,
  )
  body
}
#let pg(tag) = context {
  let obj = query(tag).first()
  link(tag, text(weight: "bold", fill: blue, str(obj.location().page())))
}
#let src(body) = text(10.8pt, style: "italic", fill: blue)[Bài giảng #body]
#let ans(body) = block(
  width: 100%,
  inset: (x: 8pt, y: 5pt),
  fill: tint,
  stroke: (left: 1.6pt + blue),
  breakable: false,
  above: 6pt,
  below: 7pt,
)[
  #set text(12pt)
  #plain[#text(weight: "bold", fill: blue)[Kết quả.] #body]
]
#let key(body) = block(
  width: 100%,
  inset: (left: 8pt, right: 2pt, y: 2pt),
  stroke: (left: 1pt + linecolor),
  breakable: false,
  above: 6pt,
  below: 7pt,
)[
  #set text(11.5pt)
  #plain[#text(weight: "bold", fill: blue)[fx-580VN X.] #body]
]
#let fig(cap, body) = figure(
  plain(body),
  kind: image,
  supplement: [Hình],
  caption: cap,
)
#let tab(cap, cols, ..cells) = {
  let values = cells.pos()
  let n = cols.len()
  figure(
    {
      set text(11pt)
      set par(
        first-line-indent: 0pt,
        justify: false,
        leading: 0.32em,
        spacing: 0.44em,
      )
      table(
        columns: cols, stroke: 0.45pt + ink, inset: (
          x: 4.5pt,
          y: 3.6pt,
        ), align: left + horizon,
        fill: (_, y) => if y == 0 { luma(94%) },
        table.header(..values.slice(0, n).map(x => strong(x))), ..values.slice(
          n,
        )
      )
    },
    kind: table,
    supplement: [Bảng],
    caption: cap,
  )
}
#let setup(body) = {
  set text(
    font: "Times New Roman",
    size: 13pt,
    lang: "vi",
    fill: ink,
    top-edge: 0.8em,
    bottom-edge: -0.2em,
  )
  set par(justify: true, leading: 0.50em, spacing: 0.82em, first-line-indent: (
    amount: 1.25cm,
    all: true,
  ))
  set page(
    paper: "a4",
    margin: (left: 2.5cm, right: 2cm, top: 2cm, bottom: 2cm),
    numbering: "1",
    header: context {
      if here().page() > 1 {
        let sections = query(heading.where(level: 1))
        let live = sections.filter(it => it.location().page() <= here().page())
        set text(size: 9.3pt, fill: blue)
        plain(
          [*COMMUNICATION SYSTEMS* #h(1fr) #if live.len() > 0 { live.last().body }],
        )
        v(3pt)
        line(length: 100%, stroke: 0.5pt + blue)
      }
    },
    footer: context {
      if here().page() > 1 {
        set text(size: 10.5pt, fill: blue)
        line(length: 100%, stroke: 0.45pt + linecolor)
        v(2pt)
        plain(
          [Lương Hải Long #h(1fr) 24DTV_DKD2 #h(1fr) *#counter(page).display()* #text(fill: ink)[\/ #counter(page).final().first()]],
        )
      }
    },
  )
  show math.equation: set text(font: "Cambria Math")
  show math.equation.where(block: true): set block(
    above: 0.55em,
    below: 0.55em,
    breakable: false,
  )
  show link: set text(fill: blue)
  set figure(gap: 0.32em)
  set figure.caption(separator: [: ])
  show figure.where(kind: table): set figure.caption(position: top)
  show figure: set block(above: 0.82em, below: 0.82em, breakable: false)
  show figure.caption: caption => [
    #set par(first-line-indent: 0pt, justify: true, leading: 0.36em)
    #context text(size: 10.8pt)[#text(
        weight: "bold",
      )[#caption.supplement #caption.counter.display(
          caption.numbering,
        )]#caption.separator#caption.body]
    #v(0.10cm)
  ]
  set heading(numbering: none)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 0pt, below: 10pt, sticky: true)[
      #align(center)[#text(16pt, weight: "bold", fill: blue)[#it.body]]
      #v(0.12cm)
      #align(center)[#rect(width: 7cm, height: 0.7pt, fill: ink)]
    ]
  }
  show heading.where(level: 2): it => block(
    width: 100%,
    above: 13pt,
    below: 6pt,
    sticky: true,
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.35em)
    #text(13.5pt, weight: "bold", fill: blue)[#it.body]
  ]
  show heading.where(level: 3): it => block(
    width: 100%,
    above: 11pt,
    below: 5pt,
    sticky: true,
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.32em)
    #text(13pt, weight: "bold", style: "italic")[#it.body]
  ]
  body
}

#show: setup

// Bìa, bảng tra cứu và công thức nhanh

#let dm-title = "Communication Systems – Comprehensive Final Examination Study Guide"
#set document(title: dm-title, author: "Lương Hải Long", keywords: (
  "Communication Systems",
  "24DTV_DKD2",
  "FETEL",
  "Ôn thi cuối kỳ",
))
#block(
  width: 100%,
  height: 100%,
  inset: (x: 16pt, y: 20pt),
  stroke: 0.7pt + ink,
)[
  #set par(
    first-line-indent: 0pt,
    justify: false,
    spacing: 0.55em,
    leading: 0.50em,
  )
  #align(center)[
    #text(13pt, weight: "bold")[ĐẠI HỌC QUỐC GIA THÀNH PHỐ HỒ CHÍ MINH \
      TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN \
      KHOA ĐIỆN TỬ – VIỄN THÔNG]
    #v(5pt)
    #text(12pt)[Bộ môn Viễn thông – Mạng \
      Department of Telecommunications – Networks]
    #v(1fr)
    #line(length: 44%, stroke: 0.75pt + blue)
    #v(9pt)
    #text(23pt, weight: "bold", fill: blue)[Communication Systems]
    #v(4pt)
    #text(16pt, weight: "bold")[Comprehensive Final Examination Study Guide]
    #v(10pt)
    #text(
      14pt,
      style: "italic",
    )[Cẩm nang ôn thi cuối kỳ môn Các hệ thống truyền thông]
    #v(9pt)
    #line(length: 44%, stroke: 0.75pt + blue)
    #v(1fr)
    #text(16pt, weight: "bold")[Lương Hải Long]
    #v(4pt)
    Lớp 24DTV_DKD2
    #v(1fr)
    #text(13pt, weight: "bold", fill: blue)[GIẢNG VIÊN]
    #v(5pt)
    Đặng Lê Khoa, PhD \
    Nguyễn Minh Trí, PhD \
    Nguyễn Thị Xuân Uyên, MSc \
    Ngô Minh Nghĩa, MSc \
    Nguyễn Dũng, Bachelor's Degree
    #v(1fr)
    #block(width: 96%, fill: tint, inset: 9pt)[
      *Bài 4–8b · 30 câu trắc nghiệm · 60 phút* \
      Lý thuyết và tính toán · Đề thi bằng tiếng Anh \
      Được sử dụng tài liệu in
    ]
    #v(1fr)
    #text(10.8pt)[Faculty of Electronics and Telecommunications (FETEL) \
      University of Science, Vietnam National University Ho Chi Minh City \
      VNUHCM-US · Thành phố Hồ Chí Minh · 2026]
  ]
]

= Tra nhanh theo từ khóa tiếng Anh <start>

#let jump(tag, eng, vie) = grid(
  columns: (1.11fr, 1.19fr, 23pt),
  gutter: 6pt,
  align: (left, left, right),
  link(tag, strong(eng)), vie, pg(tag),
)
#let groupquick(title, tag, items) = block(
  width: 100%,
  above: 6pt,
  below: 4pt,
  breakable: false,
)[
  #set par(
    first-line-indent: 0pt,
    leading: 0.24em,
    spacing: 0.25em,
    justify: false,
  )
  #block(width: 100%, fill: tint, inset: (x: 4pt, y: 3pt))[#text(
      11.9pt,
      weight: "bold",
      fill: blue,
    )[#link(tag)[#title]] #h(1fr) #pg(tag)]
  #set text(11.3pt)
  #for item in items {
    jump(..item)
    v(2pt)
  }
]
Đề có trung bình *2 phút mỗi câu*. Tìm cụm từ chính ở cột trái, đọc yêu cầu tương ứng rồi mở trang ghi bên phải. Số trang tính cả bìa, trùng với số trang trong tệp PDF.

#groupquick([Đáp số, công thức, máy tính và tự kiểm tra], <quick1>, (
  (<quick1>, [Worked answers · 4–6], [Kết quả và trang lời giải 4–6]),
  (<quick2>, [Worked answers · 7–8b], [Kết quả và trang lời giải 7–8b]),
  (<form1>, [PCM, BER, bandwidth], [Tín hiệu và băng thông]),
  (<form2>, [Entropy, CRC, Viterbi], [Mã nguồn và mã kênh]),
  (<calc>, [Casio fx-580VN X], [Thao tác phím theo dạng bài]),
  (
    <quiz>,
    [Practice test · 30 questions],
    [Đề tự luyện, đáp án tr. #pg(<solutions>)],
  ),
))
#groupquick([4 · Digital transmission], <l4>, (
  (<t4-2>, [Sampling, quantization error], [Tần số mẫu, sai số, số bit]),
  (<t4-4>, [Guard band, slot, frame rate], [Ghép kênh, thời gian khung]),
  (
    <t4-5>,
    [T1, E1, signaling, hierarchy],
    [Khung thoại, báo hiệu tr. #pg(<t4-6>)],
  ),
))
#groupquick([5 · Digital baseband modulation], <l5>, (
  (<t5-1>, [Energy, power, random variable], [Tích phân, PDF và CDF]),
  (<t5-3>, [Gaussian, threshold, BER], [Đuôi chuẩn và quyết định bit]),
  (<t5-5>, [Zero ISI, roll-off, eye opening], [Xung RC, PAM, giản đồ mắt]),
))
#groupquick([6 · Digital passband modulation], <l6>, (
  (<t6-2>, [ASK, OOK, mark, space], [Biên độ, bộ lọc FSK tr. #pg(<t6-3>)]),
  (<t6-4>, [Phase, constellation, I/Q], [Đọc góc pha, QPSK, QAM]),
  (<t6-6>, [Antipodal, unipolar, SNR], [Xác suất lỗi và ngưỡng thu]),
))
#groupquick([7 · Information theory], <l7>, (
  (<t7-2>, [Entropy, capacity, extension], [So tốc độ tin và dung lượng]),
  (<t7-4>, [Prefix, Shannon–Fano, Huffman], [Lập mã, độ dài, hiệu suất]),
))
#groupquick([8a · Linear block codes], <l8a>, (
  (<t8a-3>, [Syndrome, standard array], [Ma trận kiểm tra, sửa lỗi]),
  (<t8a-5>, [Generator polynomial, CRC], [Mã vòng và chia đa thức]),
))
#groupquick([8b · Convolutional codes], <l8b>, (
  (<t8b-2>, [State diagram, trellis], [Sơ đồ trạng thái, bit đuôi]),
  (<t8b-6>, [Viterbi, survivor, traceback], [Tính chi phí và truy vết]),
  (<t8b-7>, [Encoder, channel, sink], [Chuỗi ADC, mã kênh và QPSK]),
))

#groupquick([Phụ lục tra cứu], <gloss>, (
  (<gloss>, [Glossary · A–Z], [Từ khóa và chữ viết tắt]),
  (<figlist>, [Figures · Tables], [Hình và bảng, tr. #pg(<tablist>)]),
  (<indexslides>, [Lecture pages], [Tìm theo số trang bài giảng]),
  (<refs>, [References · Photo credits], [Tài liệu và ảnh, tr. #pg(<credits>)]),
))

= Đối chiếu đáp số · Bài 4–6 <quick1>
#let resultgrid(title, chapter, vals) = block(
  width: 100%,
  above: 8pt,
  below: 6pt,
  breakable: false,
)[
  #set par(
    first-line-indent: 0pt,
    justify: false,
    leading: 0.26em,
    spacing: 0.25em,
  )
  #set text(11.3pt)
  #block(width: 100%, fill: tint, inset: (
    x: 4pt,
    y: 3.5pt,
  ))[#text(11.8pt, weight: "bold", fill: blue)[#title] #h(1fr) *Trang*]
  #for (i, row) in vals.enumerate() {
    let tag = label("p" + str(chapter) + "-" + str(i + 1))
    grid(
      columns: (31pt, 1.05fr, 2.36fr, 24pt),
      gutter: 3pt,
      align: (left, left, left, right),
      link(tag, strong(str(chapter) + "." + str(i + 1))),
      row.at(0),
      row.at(1),
      pg(tag),
    )
    v(2.8pt)
  }
]
#resultgrid([4 · PCM và ghép kênh], 4, (
  ([Audio · 1 024 mức], [10 bit/mẫu, 30 nghìn mẫu/s, 300 kbit/s]),
  ([FDM · 10 kênh], [9 dải bảo vệ, tổng 45,4 kHz]),
  ([ASCII · parity], [7 → 8 bit/ký tự, 700 → 800 kbit/s]),
  ([CD · 16 bit], [480 kbit/s ở Nyquist, 705,6 kbit/s ở 44,1 kHz]),
  ([TV · 20% above], [10,8 triệu mẫu/s, 10 bit/mẫu, 108 Mbit/s]),
  ([TDM · 4 nguồn], [32 bit, 200 khung/s, 5 ms, 6,4 kbit/s]),
  ([100 và 300 kbit/s], [4 bit, 100 000 khung/s, 10 µs, 400 kbit/s]),
  ([Telemetry], [9 bit, 576 mẫu/s/kênh, 26 049,6 bit/s]),
  ([ECG · 10 nguồn], [400 mẫu/s/kênh, 9 bit/mẫu, 36 kbit/s]),
))
#resultgrid([5 · Năng lượng, xác suất và băng gốc], 5, (
  (
    [Bốn dạng sin],
    [$pi$, $pi$, $pi$, $4pi$. Nhân biên độ với $k$ thì $E'=abs(k)^2 E$.],
  ),
  ([Power signals], [$A^2$, $1/2$, trường hợp cuối $E=infinity$, $P=0$]),
  ([Three flips], [$P(X>1)=3p^2-2p^3$]),
  ([Gaussian], [0,5 · 0,09121 · 0,97725]),
  ([5 Mbit/s], [16-PAM, 1,25 MBd, 781,25 kHz]),
  ([24 Mbit/s], [8-PAM, 8 MBd, 5 MHz. 16-PAM dùng 3,75 MHz.]),
  ([Sinc · 40 kBd], [20 kHz, $T=25$ µs, triệt tại $k T$ với $k!=0$ nguyên]),
  ([16-PAM], [1,5 kHz lý tưởng, 1,8 kHz với $r=0.2$]),
  ([4-ary pulses], [5 xung/mẫu, 25 kHz và 31,25 kHz]),
  ([30 kHz available], [16-PAM, 48 kBd, cần 28,8 kHz]),
))
#resultgrid([6 · Điều chế thông dải], 6, (
  ([OOK · 10110000], [5 µs/bit, 4 chu kỳ khi bật, 240 kHz]),
  (
    [FSK · hai tần số],
    [$Delta f=150$ Hz. Nếu phổ tiếp giáp, BPF 300 Hz, LPF 150 Hz.],
  ),
  ([2 Mbit/s], [BPSK, QPSK, 8-PSK, 16-QAM → 2,4 · 1,2 · 0,8 · 0,6 MHz]),
  ([PCM → QPSK], [27,2 kBd và 54,4 kHz. Thực tế 32 kBd và 64 kHz.]),
  ([8-QAM], [Tối đa 6 Mbit/s khi $r=0$]),
  ([Binary · $r=1$], [PSK 2 MHz, FSK 2,1 MHz]),
  ([Binary · $r=0.2$], [PSK 1,2 MHz, FSK 1,3 MHz]),
  ([Four levels], [4-PSK 1 MHz, 4-FSK 1,3 MHz]),
  ([Radio · 5 MHz], [16-QAM vừa kênh, 3,75 MHz, 3,2 bit/s/Hz]),
  ([DSB spectrum], [Băng gốc 150 kHz, thông dải 300 kHz]),
))

== Trước khi chọn đáp án băng thông
Nếu đề cho *bit rate*, chia cho số bit mỗi ký hiệu trước. Nếu cho *baud rate*, dùng ngay. Với cùng $R_s$ và $r$, băng thông DSB gấp đôi băng gốc một phía. Với FSK, cộng thêm khoảng cách giữa hai tần số ngoài cùng. Xem tr. #pg(<form1>).

= Đối chiếu đáp số · Bài 7–8b <quick2>
#resultgrid([7 · Thông tin và mã hóa nguồn], 7, (
  ([Equiprobable], [2 bit/ký hiệu, 20 bit/s]),
  ([Unequal], [1,79248 bit/ký hiệu, 17,9248 bit/s]),
  ([Shannon–Fano], [2,30 bit/từ, 96,43%]),
  ([Kênh 2 Mbit/s], [Huffman theo cặp, 1,638 Mbit/s, 92,55%]),
  ([Huffman], [2,30 bit/từ, 96,43%. Cây có thể đổi nhãn nhánh.]),
  ([Every µs], [1,84644 bit/ký hiệu, 1,84644 Mbit/s]),
  ([Seven messages], [1,96875 bit/từ, hiệu suất 100%]),
  ([Compact code], [$H approx 1.68548$, 1,7 bit/từ, 99,15%]),
  ([Three messages], [95,10% ở bậc 1 và 98,38% ở bậc 2, $29/9$ bit/cặp]),
))
#resultgrid([8a và 8b · Mã hóa, giải mã và ghép hệ thống], 8, (
  ([Block code], [$U=110100$. $S=000$ hoặc 011, sửa bit 5 ở (c).]),
  ([CRC · 8 bit], [$U=10010011011$. Phát hiện lỗi, $S=011$.]),
  ([CRC · 9 bit], [$U=101110001010$. $S=000$ dù đã sai 2 bit.]),
  ([Convolutional], [11, 10, 00, 10, 00, 01, 10, 01, 11, 00 có hai bit đuôi.]),
  ([Viterbi], [Chi phí 1. Chuỗi 0100, bỏ đuôi còn 01.]),
  ([CRC → QPSK], [10110100, 160 kbit/s, 96 kHz. Thu 11100001, loại khối.]),
  ([ADC → QPSK], [00110011, đệm 0. Sau mã 18 kbit/s, 9 kBd, 11,7 kHz.]),
))
== Từ nào quyết định cách tính
#tab(
  [Đọc đúng giới hạn và đơn vị mà đề tiếng Anh yêu cầu],
  (1.03fr, 1.74fr),
  [Cụm từ],
  [Thao tác],
  [at least, minimum number of bits],
  [Chọn số nguyên nhỏ nhất thỏa bất đẳng thức. Thử lại số nguyên ngay dưới nó.],
  [20% above the Nyquist rate],
  [Nhân $2B$ với 1,2. Với _twice the Nyquist rate_, nhân $2B$ với 2.],
  [no overhead, extra bits],
  [Không cộng bit phụ khi đề ghi _no overhead_. Nếu thêm $x%$ trên dữ liệu, nhân với $1+x/100$.],
  [one-sided, passband, separation],
  [Xét một phía ở băng gốc, cả hai biên quanh $f_c$ khi điều chế DSB. Với FSK cộng thêm khoảng cách hai tâm ngoài cùng.],
  [per codeword, per source symbol],
  [Với nhóm $n$ ký hiệu, độ dài theo từ là $overline(L)_n$, còn theo ký hiệu gốc là $overline(L)_n/n$.],
  [no error detected, correct data],
  [Số dư 0 chỉ cho biết đã qua phép kiểm tra. Muốn khẳng định hai chuỗi giống nhau, cần thêm thông tin.],
  [MSB first, zero termination],
  [Đọc bit cao trước. Phân biệt đệm đủ khối với đưa thanh ghi mã chập về 0.],
)

#plain[#text(
  11.4pt,
)[*Ba chỗ nên đối chiếu.* Nhãn QPSK thay đổi theo hình, xem tr. #pg(<t6-4>). Phép tính Shannon–Fano ở tr. #pg(<check7>) và một ô bảng chuẩn ở tr. #pg(<v8a-0>) có ghi chú về số liệu khác với slide.]]

= Công thức nhanh · Tín hiệu và băng thông <form1>

== Số hóa và ghép kênh
#tab(
  [Từ băng thông nguồn đến tốc độ đường truyền],
  (1.1fr, 2.2fr, 0.38fr),
  [Đề cho hoặc hỏi],
  [Cách tính],
  [Tr.],
  [Lấy mẫu băng gốc],
  [$f_N=2B$, $T_s=1/f_s$, đặt $f_s>=f_N$.],
  [#pg(<t4-2>)],
  [Lượng tử đều],
  [$Delta=(V_max-V_min)/L$, $abs(e)_max=Delta/2$ khi không quá tải. Với dải $plus.minus m_p$, $abs(e)_max=m_p/L$.],
  [#pg(<p4-8>)],
  [Độ dài từ PCM],
  [$n=ceil(log_2 L)$, $R_b=n f_s$. Với sai số tương đối $epsilon$, chọn $2^n>=1/epsilon$ cho dải đối xứng.],
  [#pg(<p4-9>)],
  [FDM, TDM],
  [$B=N B_c+(N-1)B_g$. Mỗi khung $N_F$ bit, $F$ khung/s cho $T_F=1/F$, $R=N_F F$.],
  [#pg(<t4-4>)],
  [Thoại PCM],
  [8 kHz, 8 bit/mẫu → 64 kbit/s. Mỗi khung 125 µs. T1 có 193 bit, E1 có 256 bit.],
  [#pg(<t4-5>)],
)

== Năng lượng, nhiễu và quyết định
$
  E=integral_(-infinity)^infinity abs(x(t))^2 dif t, quad P=lim_(T->infinity) 1/T integral_(-T/2)^(T/2) abs(x(t))^2 dif t.
$

Với $X$ chuẩn, trung bình $mu$, độ lệch chuẩn $sigma$, đặt $z=(a-mu)/sigma$. Đuôi phải $P(X>=a)=Q(z)$, đuôi trái $P(X<=a)=1-Q(z)$. Với $gamma=10^((E_b/N_0)_"dB"/10)$ biểu diễn $E_b/N_0$ tuyến tính, BER đơn cực là $Q(sqrt(gamma))$, đối cực là $Q(sqrt(2gamma))$. Thao tác máy ở tr. #pg(<calc3>).

== Tạo dạng xung và điều chế
#tab(
  [Đặt $k=log_2 M$, $R_s=R_b/k$ và $T=1/R_s$],
  (1.04fr, 2.2fr, 0.38fr),
  [Mô hình],
  [Quan hệ],
  [Tr.],
  [PAM, baseband],
  [$W=(1+r)R_s/2$. Giới hạn $R_s<=2W/(1+r)$.],
  [#pg(<t5-6>)],
  [Zero ISI],
  [$h(0)=1$, $h(j T)=0$ với $j$ nguyên khác 0 sau chuẩn hóa.],
  [#pg(<t5-5>)],
  [ASK, PSK, QAM],
  [$B=2W=(1+r)R_s$. Mép dưới và trên là $f_c plus.minus W$.],
  [#pg(<t6-1>)],
  [FSK, MFSK],
  [$B=2W+f_max-f_min$. Với hai tần số, $f_max-f_min=2Delta f$.],
  [#pg(<t6-3>)],
  [Chọn số mức],
  [Tìm $k$ nhỏ nhất từ giới hạn băng thông, làm tròn lên rồi chọn $M=2^k$. Kiểm tra lại $B$.],
  [#pg(<p5-6>)],
)

*Đổi đơn vị.* 1 MBd là $10^6$ ký hiệu/s. Một kBd ứng với chu kỳ 1 ms. Tiền tố k, M đưa vào tốc độ và băng thông theo cùng hệ thập phân. Một byte gồm 8 bit.

= Công thức nhanh · Mã nguồn và mã kênh <form2>

== Entropy, tốc độ và hiệu suất
$ I_i=-log_2 p_i, quad H=-sum_i p_i log_2 p_i, quad 0<=H<=log_2 M. $
$
  overline(L)_n=sum_i p_i ell_i, quad eta=(n H)/overline(L)_n, quad R_"mã"=r (overline(L)_n)/n.
$

Trong tổng độ dài, $p_i$ là xác suất của *nhóm* có từ mã dài $ell_i$. Với nguồn độc lập, nhân xác suất các ký hiệu để được xác suất nhóm. So $r H$ với dung lượng trước, rồi kiểm tra tốc độ của mã vừa dựng. Shannon–Fano chia danh sách giảm dần thành hai nhóm gần cân bằng. Huffman ghép hai trọng số nhỏ nhất và xếp lại sau từng lần.

== Mã khối, Hamming và CRC
#tab(
  [Mọi tổng bit trong ma trận và đa thức nhị phân là XOR],
  (1fr, 2.3fr, 0.38fr),
  [Tìm],
  [Công thức hoặc thao tác],
  [Tr.],
  [Từ mã],
  [$U=m G$, $R_c=k/n$, $2^k$ từ mã. XOR các hàng của $G$ ứng với các bit 1 trong $m$.],
  [#pg(<t8a-2>)],
  [Khả năng mã],
  [$d_min=min_(U!=0) w(U)$. Phát hiện đến $d_min-1$ lỗi hoặc sửa đến $floor((d_min-1)/2)$ lỗi.],
  [#pg(<p8-1>)],
  [Hội chứng],
  [$S=r H^T=e H^T$. Nếu đúng một lỗi, tìm cột $H$ bằng $S^T$.],
  [#pg(<t8a-3>)],
  [Hamming],
  [$m$ bit kiểm tra cho $n=2^m-1$, $k=n-m$, $d_min=3$.],
  [#pg(<t8a-4>)],
  [CRC, MSB trước],
  [Đa thức bậc $q$ → nối $q$ số 0, chia XOR, lấy dư đủ $q$ bit thay phần 0. Chia cả từ nhận cho cùng đa thức.],
  [#pg(<t8a-5>)],
)

== Mã chập (7, 5) và Viterbi
Với trạng thái $(x,y)$ và bit vào $u$, ghi theo thứ tự $v_1=u xor x xor y$, $v_2=u xor y$, trạng thái tiếp là $(u,x)$. Từ đầu $00$, nếu kết thúc về 0 thì thêm hai bit 0. Chuỗi $L$ bit tạo $2(L+2)$ bit ra. Nếu đề không kết thúc, tạo $2L$ bit.

Viterbi dùng số bit khác trên nhánh làm chi phí. Cộng chi phí đường cũ rồi giữ giá trị nhỏ nhất *cho từng trạng thái đến*. Chọn trạng thái cuối theo đề và truy ngược các bit vào. Xem lưới ở tr. #pg(<p8-5>).

*Ghép nhiều khối.* Đếm số bit thực phát sau đệm và mã hóa trước khi chia cho $log_2 M$. Bài 8.7 đi theo thứ tự 8 bit ADC → 9 bit đã đệm → 18 bit mã → 9 ký hiệu QPSK. Xem tr. #pg(<p8-7>).

// Hướng dẫn Casio fx-580VN X

= Casio fx-580VN X · Hướng dẫn thao tác <calc>

== C1. Chọn chế độ và đọc kết quả <calc1>

Các tên menu dưới đây theo giao diện tiếng Anh của dòng ClassWiz fx-580VN X. Dấu → giữa hai tên phím chỉ thứ tự bấm. Trong mẫu toán, *phím mũi tên phải* đưa con trỏ ra ngoài căn, phân số hoặc số mũ. Dấu chấm trên phím số dùng để nhập phần thập phân. Không gõ đơn vị vào máy.

*Bắt đầu.* Bấm *ON*, bấm *MENU*, di chuyển đến biểu tượng *Calculate* và xác nhận bằng *=*. Muốn chuyển sang *Distribution* hoặc *Base-N*, làm lại thao tác chọn biểu tượng. *AC* xóa phép đang nhập. Dùng mũi tên lên để gọi lại phép vừa tính, mũi tên trái hoặc phải để đến vị trí cần sửa và *DEL* để xóa ký tự.

#tab(
  [Cài đặt phục vụ từng dạng bài],
  (1.2fr, 1.6fr, 1.4fr),
  [Mục tiêu],
  [Thao tác],
  [Kiểm tra],
  [Nhập như sách],
  [SHIFT → MENU (SETUP) → 1 (Input/Output) → 1 (MathI/MathO)],
  [Phân số có tử và mẫu riêng.],
  [Đọc góc theo độ],
  [SHIFT → MENU → 2 (Angle Unit) → 1 (Degree)],
  [$sin(30 degree)=0.5$ khi nhập 30.],
  [Tích phân chứa sin],
  [SHIFT → MENU → 2 → 2 (Radian)],
  [$sin(pi/2)=1$.],
  [Tránh làm tròn sớm],
  [SHIFT → MENU → 3 (Number Format) → 3 (Norm) → 2 (Norm 2)],
  [Phép chia $1 div 200$ hiển thị 0,005 khi đổi sang thập phân.],
)

*Phân số và thập phân.* Nhập $1 div 3$ rồi *=*. Nếu màn hình hiện phân số, bấm *S$⇔$D* để đổi dạng. Cũng có thể dùng *SHIFT → =* ngay khi kết thúc biểu thức để nhận xấp xỉ. Để tính tiếp, dùng *Ans* thay cho dãy số thập phân đã chép ra giấy.

*Số âm và lũy thừa.* Phím *(-)* nhập dấu âm của một số. Phím trừ dùng giữa hai toán hạng. Để nhập $4 times 10^(-6)$, bấm 4 → phím $times 10^x$ → *(-)* → 6. Để nhập $2^9$, bấm 2 → phím $x^□$ → 9 → mũi tên phải → *=*. Kết quả phải là 512.

*Bộ nhớ.* Sau khi tính xong, bấm *STO* rồi phím có chữ *A* màu đỏ để lưu kết quả vào A. Khi dùng A trong biểu thức mới, bấm *ALPHA* rồi phím có chữ A. Để xem các biến, bấm *SHIFT → STO (RECALL)*. Lưu lại giá trị trước khi tính thứ khác nếu còn cần nó.

*Kiểm tra dấu ngoặc.* Muốn lấy nghịch đảo của cả tích, nhập $1 div (40 times 10^3)$ rồi *=*. Đọc $0.000025$ s. Nhân tiếp với $10^6$ được 25 µs. Nếu bỏ ngoặc và nhập $1 div 40 times 10^3$, kết quả sẽ là 25 ngay khi chưa đổi đơn vị. Nhầm lẫn này làm thời gian ký hiệu sai một triệu lần.

#pagebreak()
== C2. PCM, số mức, tốc độ khung và băng thông <calc2>

*Logarit cơ số 2.* Ở MathI, bấm phím log có ô cơ số, gõ 2 vào ô nhỏ, bấm mũi tên phải rồi nhập 1024 và bấm *=*. Kiểm tra máy cho 10. Cách nhập tương đương là *ln → 1024 → ) → ÷ → ln → 2 → ) → =*. Dùng cách thứ hai nếu cần tính nhiều số hạng với cùng mẫu $ln 2$.

*Bài 4.8, từ sai số đến tốc độ truyền.* Sai số 0,2% theo đỉnh tương ứng $0.2/100$. Nhập các hàng sau trong Calculate. Mỗi hàng kết thúc bằng *=*. Nếu dùng dấu ngoặc tròn trên máy, bấm đủ dấu đóng ngoặc trước khi nhân tiếp.

#tab(
  [Dãy thao tác cho năm kênh đo xa],
  (1.45fr, 1.25fr, 1.75fr),
  [Nhập],
  [Máy trả về],
  [Ý nghĩa],
  [$100 div 0.2$],
  [500],
  [Số mức tối thiểu.],
  [$ln("Ans") div ln(2)$],
  [8,965784285],
  [Chọn 9 bit, không làm tròn xuống.],
  [$2^9$],
  [512],
  [Số mức với mã nhị phân.],
  [$2 times 240 times 1.2$],
  [576],
  [Mẫu/s cho một kênh.],
  [$"Ans" times 9 times 5$],
  [25 920],
  [Tốc độ trước khi thêm bit phụ.],
  [$"Ans" times (1+0.5 div 100)$],
  [26 049,6],
  [Tốc độ trung bình theo bit/s.],
)

*Bài 4.7, khung ngắn nhất.* Tính $300 div 100=3$. Viết trên giấy một khe cho nguồn chậm, ba khe cho nguồn nhanh. Nhập $100 times 10^3 div 1$ được 100 000 khung/s. Bấm $1 div "Ans" times 10^6$ được 10 µs. Dùng $4 times 100000$ để kiểm tra tổng tốc độ. Ans khi này là 10, không còn là 100 000.

*Bài 5.5, chọn số mức.* Nhập $2 times 1 div (1+0.25)$ được 1,6 MBd. Bấm $5 div "Ans"$ được 3,125. Trên giấy chọn 4 bit rồi tính $2^4=16$. Nhập $5 div 4$ được 1,25 MBd. Bấm $"Ans" times 1.25 div 2$ cho 0,78125 MHz, đúng là dưới 1 MHz.

*Bài 6.9, chuyển sang thông dải.* Nhập $12 div 4 times (1+0.25)$ cho 3,75 MHz với 16-QAM. Gọi lại biểu thức, sửa 4 thành 2 để kiểm tra QPSK, nhận 7,5 MHz. Không chia đôi một lần nữa ở bước tính DSB.

*Bài 6.2, xác định hai mép bộ lọc.* Bấm $(1500-1200) div 2$ rồi *=*, nhận 150 Hz. Lưu vào A. Nhập $1200+A$ và $1500-A$, mỗi lần gọi A bằng *ALPHA → A*. Nếu hai dải tiếp xúc thì cả hai mép trong phải trùng nhau ở 1 350 Hz. Hai mép ngoài là $1200-A=1050$ và $1500+A=1650$ Hz.

*Bài 6.7, phân biệt FSK và PSK.* Giữ đơn vị MHz. Bấm $(1+0.2) times 1$ rồi *=* để tính PSK, được 1,2. Bấm tiếp $+100 div 1000$ rồi *=* để thêm đúng khoảng cách 100 kHz giữa hai tần số FSK. Máy cho 1,3 MHz.

#pagebreak()
== C3. Tích phân năng lượng, Normal CD và BER <calc3>

*Bài 5.1.* Chọn *Calculate*, cài *Radian* theo C1. Bấm phím $integral$, chọn ô hàm, nhập *sin → x → )* rồi phím bình phương. Di chuyển đến cận dưới nhập 0, đến cận trên nhập $2 times pi$ với phím SHIFT và phím mang ký hiệu $pi$. Kiểm tra màn hình hiện đúng

$ integral_0^(2pi) (sin x)^2 dif x. $

Bấm *=* được 3,141592654. Đổi dấu cả hàm sin rồi bình phương, kết quả giữ nguyên. Nhân cả xung với 2 trước khi bình phương sẽ cho $4pi$. Khi cần chứng minh năng lượng phân kỳ, dùng giới hạn trong lời giải. Tích phân số trên một đoạn hữu hạn không chứng minh được phân kỳ.

*Bài 5.4.* Từ mật độ trong đề, đọc $mu=4$ và $2sigma^2=18$ nên $sigma=3$. Bấm *MENU → Distribution → =* để vào phương thức, rồi *2 (Normal CD)*. Nhập *Lower → = → Upper → = →* $sigma$ *→ = →* $mu$ *→ =*. Nếu màn hình còn ở dòng xác nhận, bấm *=* lần nữa. Khi đang xem kết quả, bấm *=* để trở về bảng nhập.

#tab(
  [Nhập theo đơn vị của biến gốc. Hai cận xa trung bình mười độ lệch chuẩn thay cho vô cực ở độ chính xác hiển thị],
  (1.1fr, 0.83fr, 0.82fr, 0.5fr, 0.5fr, 1fr),
  [Biến cố],
  [Lower],
  [Upper],
  [$sigma$],
  [$mu$],
  [Xác suất],
  [$X>=4$],
  [4],
  [34],
  [3],
  [4],
  [0,500000],
  [$X<=0$],
  [$-26$],
  [0],
  [3],
  [4],
  [0,091211],
  [$X>=-2$],
  [$-2$],
  [34],
  [3],
  [4],
  [0,977250],
)

*Hàm đuôi và BER.* Để tính $Q(z)$, dùng Normal CD với Lower bằng $z$, Upper bằng 10 khi $z$ nằm trong khoảng đang khảo sát, $sigma=1$, $mu=0$. Với BPSK ở 6 dB, tính $sqrt(2 times 10^(6/10)) approx 2.821727$ trước, ghi đủ chữ số rồi nhập vào Lower. Kết quả xấp xỉ 0,00238829. Normal PD chỉ cho giá trị mật độ. Đừng trừ hai mật độ để tính xác suất.

*Bài 5.3.* Mở lại Distribution. Chọn *Binomial CD* ở trang menu tiếp theo, chọn *Variable*, lần lượt nhập $x=1$, $N=3$, $p=0.5$ và xác nhận. Kết quả 0,5 là $P(X<=1)$. Cần $P(X>1)$ thì lấy $1-0.5$. Với đồng xu lệch, thay $p$ nhưng vẫn lấy phần bù. Chọn *Binomial PD* khi cần đúng một giá trị của $X$.

*Từ dB sang số tuyến tính.* Trong Calculate, nhập 10, bấm phím lũy thừa rồi đặt cả phép chia $6 div 10$ trong ô mũ. Ra khỏi ô bằng mũi tên phải và nhấn *=*. Kiểm tra $10^(6/10) approx 3.981071706$. Để tính đối số hàm Q của BPSK, bấm phím căn, nhập $2 times "Ans"$ trong căn rồi *=*. Với tín hiệu đơn cực ở cùng tỉ số năng lượng bit, chỉ lấy căn của 3,981071706.

#pagebreak()
== C4. Entropy, hiệu suất và tọa độ chòm sao <calc4>

*Bài 7.4.* Vào *Calculate*. Khi không dùng mẫu log cơ số, hãy đưa mẫu số chung $ln 2$ ra ngoài. Phải đổi dấu *cả tổng*. Với hai xác suất 0,8 và 0,2, có thể tránh nhầm phím âm bằng cách nhập 0 trừ tổng.

$ (0-(0.8 times ln(0.8)+0.2 times ln(0.2))) div ln(2). $

Bấm *=* rồi kiểm tra $0.7219280949$. Lưu số này vào A bằng *STO → A*. Nhập 2.1 → × → ALPHA → A → =, nhận xấp xỉ 1,516049 Mbit/s. Nếu thấy số âm, kiểm tra dấu trước ngoặc ngoài cùng.

#tab(
  [Dùng lại entropy đã lưu, với mã Huffman ghép hai ký hiệu],
  (2.4fr, 1.05fr, 1.35fr),
  [Nhập trong Calculate],
  [Kết quả],
  [Đại lượng],
  [$0.64+0.16 times 2+(0.16+0.04) times 3$],
  [1,56],
  [Bit/cặp],
  [$"Ans" div 2$],
  [0,78],
  [Bit/ký hiệu gốc],
  [$"Ans" times 2.1$],
  [1,638],
  [Mbit/s sau mã],
  [$2 times A div 1.56 times 100$],
  [92,554884],
  [Hiệu suất (%)],
)
Trong biểu thức cuối, nhập A bằng *ALPHA* và phím có chữ A. Trước khi bấm máy, vẫn phải lập cây, đọc từng độ dài và ghép đúng xác suất với từ mã tương ứng.

*Ba trường hợp kiểm tra nhanh.* Bài 7.1 có bốn thông báo đồng xác suất. Nhập $ln(4) div ln(2) times 10$ được 20 bit/s. Với Bài 7.5, dùng lại entropy trong Bài 7.3, lưu vào A. Nhập $2 times 0.8+3 times 0.1+4 times 0.1$ được 2,3. Bấm $A div "Ans" times 100$ rồi *=* để được 96,43%.

Ở Bài 7.7, các tích đã có chung mẫu 64. Nhập $(32+32+24+16+10+6+6) div 64$ rồi *=*. Cả entropy và độ dài trung bình cùng bằng 1,96875. Vì vậy hiệu suất là 100%.

*Bài 8.6.* Đọc hai dấu của $I+j Q$ thường nhanh hơn đổi sang góc. Nếu cần kiểm tra góc pha, vào *Calculate*, chọn *Degree*. Bấm *SHIFT → + (Pol)*, nhập hoành độ, dùng *SHIFT → )* để gõ dấu phẩy ngăn hai tọa độ, nhập tung độ, đóng ngoặc và bấm *=*. Thử với điểm ở phần tư IV.

$ op("Pol")(0.3,-0.4) quad => quad rho=0.5, quad theta approx -53.1301 degree. $

Dấu âm trước 0,4 phải nhập bằng phím *(-)*. Góc nằm ở phần tư IV, do đó nhận 10 theo chòm sao đề 8.6. Kiểm tra $op("Pol")(-1.2,-1)$ cho góc khoảng $-140.19 degree$, nằm ở phần tư III nên nhận 00.

#ans[Không làm tròn pha trước khi quyết định vùng. Đối với sơ đồ ở đề 8, thứ tự các phần tư I, II, III, IV tương ứng 11, 01, 00, 10. Nhãn này phụ thuộc hình.]

#pagebreak()
== C5. Base-N, phép XOR và kiểm tra đường Viterbi <calc5>

*Đổi hệ.* Bấm *MENU*, chọn *Base-N* và xác nhận bằng *=*. Kiểm tra chỉ báo Dec. Bấm phím mang nhãn *DEC*, nhập 51 rồi *=*, sau đó dùng phím *BIN*. Đọc tám bit cuối thành 00110011. Muốn đổi ngược, chọn *BIN* trước khi nhập 110011, bấm *=* rồi *DEC*. Với bộ mã $(7,5)$, nhập từng số ở *OCT*, xác nhận và bấm *BIN* để nhận 111 và 101.

*Giới hạn.* Base-N dùng số nguyên. Phần thập phân của phép chia có thể bị cắt nên hãy tính điện áp ADC trong Calculate trước. Nếu máy hiển thị nhiều số 0 ở đầu, chỉ lấy số bit mà đề quy định. Vẫn phải giữ các số 0 ở giữa và ở cuối dãy.

*XOR theo bit.* Trong Base-N, chọn *BIN*, gõ dãy đầu rồi *OPTN → 5 (xor)*, gõ dãy sau và bấm *=*. Kiểm tra thử $1010 xor 1100=0110$. Trong Bài 8.1, đảo bit thứ năm tính từ trái của 110110 bằng $110110 xor 000010=110100$.

#tab(
  [Bài 8.6. Chia CRC bằng XOR với đa thức 1001 đã dịch],
  (0.72fr, 1.1fr, 1.25fr, 1.12fr),
  [Lượt],
  [Đang xét],
  [Sau OPTN → xor],
  [Kết quả 8 bit],
  [1],
  [11100001],
  [10010000],
  [01110001],
  [2],
  [01110001],
  [01001000],
  [00111001],
  [3],
  [00111001],
  [00100100],
  [00011101],
  [4],
  [00011101],
  [00010010],
  [00001111],
  [5],
  [00001111],
  [00001001],
  [00000110],
)

Mỗi lượt căn bit 1 đầu của 1001 với bit 1 cao nhất còn lại. Nhập hàng mới bằng kết quả vừa ghi rồi lặp phép xor. Dừng khi còn dưới bốn bit có nghĩa. Ba bit cuối 110 cho biết khối không qua kiểm tra. *Không dùng phím chia số nguyên để thay phép chia đa thức.*

*Kiểm tra từ mã khối.* Trong Bài 8.7, khối 110 chọn hai hàng đầu của ma trận sinh. Trong BIN, gõ 110100 → *OPTN → 5* → 011010 → *=*. Kết quả 101110 là sáu bit cuối của dãy mã. Không cộng số học hai hàng.

*Kiểm tra mã chập.* Từ trạng thái 10, bit mới 0 cho hai tổng $0 xor 1 xor 0$ và $0 xor 0$. Trong BIN, nhập 0 → *OPTN → 5* → 1 → *OPTN → 5* → 0 → *=* được 1. Tổng thứ hai cho 0. Ghi cặp 10 rồi mới cập nhật trạng thái thành 01.

*Viterbi.* Ghi bốn trạng thái thành bốn hàng trên giấy. So từng cặp bằng XOR, đếm số bit 1 rồi cộng với chi phí đường trước. Ví dụ $11 xor 10=01$ cho chi phí 1. Tại mỗi nút chỉ giữ đường có tổng nhỏ nhất. Sau truy vết, kiểm tra một lượt toàn dãy của Bài 8.5 bằng $00111111 xor 00111011=00000100$. Chỉ một vị trí khác nhau nên chi phí bằng 1.

#key[Kết thúc phép tính nhị phân bằng *MENU → Calculate → =* trước khi nhập lại logarit, số thập phân hay phần trăm. Hướng dẫn của Casio được dẫn ở tr. #pg(<refs>).]

// 4 · Digital Transmission of Analog Signals

= 4 · Truyền dẫn số <l4>

== 4.1. Từ tín hiệu tương tự đến dãy xung <t4-1>

Trong *truyền dẫn số* (_digital transmission_), thông tin đi giữa hai hay nhiều điểm dưới dạng xung nhị phân hoặc xung có các mức rời rạc. Nguồn có thể là dữ liệu số, tiếng nói hoặc hình ảnh. Đường truyền có thể là đôi dây kim loại, cáp đồng trục, sợi quang hoặc đường vô tuyến. #src[4 · tr. 3–6]

*Vì sao có thể truyền xa?* Bộ lặp tái tạo (_regenerative repeater_) quyết định mức đã phát rồi tạo lại xung. Khi quyết định đúng, nhiễu biên độ của chặng trước không cộng dồn sang chặng sau. Nếu quyết định sai, bit sai vẫn được truyền tiếp. Mã sửa sai giúp khôi phục dữ liệu trong giới hạn của mã.

Mạch số có thể có chi phí thấp, hỗ trợ mã hóa bảo mật (_encryption_) và ghép chung thoại, video, dữ liệu. Đổi lại, hệ thống thường cần băng thông lớn hơn, mạch khôi phục đồng hồ (_clock recovery_), bộ chuyển đổi A/D và D/A cho nguồn tương tự, cùng giao tiếp phù hợp khi nối với thiết bị tương tự đời cũ.

#tab(
  [Nhận dạng điều chế xung theo đại lượng mang tin],
  (0.85fr, 1.35fr),
  [Phương pháp],
  [Khi biên độ mẫu thay đổi],
  [PWM · Pulse Width Modulation],
  [Độ rộng xung biến thiên tỉ lệ với biên độ mẫu.],
  [PPM · Pulse Position Modulation],
  [Vị trí xung trong khe thời gian thay đổi. Độ rộng xung giữ nguyên.],
  [PAM · Pulse Amplitude Modulation],
  [Biên độ xung thay đổi. Vị trí và độ rộng xung giữ nguyên.],
  [PCM · Pulse Code Modulation],
  [Mỗi mức lượng tử được biểu diễn bằng một từ mã nhị phân có độ dài cố định.],
)
#fig(
  [Cùng bốn mẫu dương, đọc lần lượt bề rộng, vị trí, chiều cao và từ mã hai bit.],
)[
  #set text(size: 11pt)
  #let pulse4(x, span, h) = layout(s => {
    let w = s.width
    let a = x * w
    let b = (x + span) * w
    let y = 20pt - h * 1pt
    box(width: w, height: 24pt, {
      place(top + left, curve(
        curve.move((0pt, 20pt)),
        curve.line((a, 20pt)),
        curve.line((a, y)),
        curve.line((b, y)),
        curve.line((b, 20pt)),
        curve.line((w, 20pt)),
        stroke: 1.2pt + blue,
      ))
    })
  })
  #let levels = (1, 3, 2, 1)
  #grid(
    columns: (2.6cm, 1fr, 1fr, 1fr, 1fr),
    align: center + horizon,
    inset: (y: 1.6pt),
    stroke: (x, y) => (
      left: if x != 0 { 0.4pt + linecolor },
      right: if x == 4 { 0.4pt + linecolor },
    ),
    fill: (_, y) => if y == 0 { tint },
    [*Mức mẫu*], [1], [3], [2], [1],
    [*PWM*], ..levels.map(i => pulse4(0.1, 0.23 * i, 15)),
    [*PPM*], ..levels.map(i => pulse4(0.2 * i, 0.18, 15)),
    [*PAM*], ..levels.map(i => pulse4(0.1, 0.18, 6 * i)),
    [*PCM*], [$01$], [$11$], [$10$], [$01$],
  )
]

PCM phổ biến trong mạng điện thoại chuyển mạch công cộng (PSTN). Về chức năng, đây là *mã hóa nguồn* (_source coding_). Trong biểu diễn ở bài giảng, có xung ứng với 1, không có xung ứng với 0. Các xung có cùng biên độ và độ rộng. #src[4 · tr. 7–9]

*Đọc hình.* Khi mức mẫu tăng từ 1 lên 3, xung PWM rộng gấp ba, xung PPM dịch sang phải, xung PAM cao gấp ba. Mã nhị phân tự nhiên đổi từ $01$ thành $11$.

#pagebreak(weak: true)
== 4.2. PCM · Lấy mẫu, lượng tử hóa và mã hóa <t4-2>

*Đường đi của một mẫu.* Bộ lọc giới hạn phổ trước khi lấy mẫu. Mạch lấy mẫu và giữ (_sample and hold_) giữ điện áp ổn định trong lúc ADC lượng tử hóa và mã hóa. Bộ P/S chuyển từ mã song song thành dãy bit nối tiếp. Ở đầu thu, S/P ghép lại từ mã, DAC đổi mã thành mức tương tự, mạch giữ và bộ lọc thông thấp tái tạo tín hiệu. Vi mạch tích hợp mã hóa và giải mã PCM gọi là _codec_. #src[4 · tr. 9–11]

#fig(
  [Một kênh PCM đơn hướng. Xung lấy mẫu, đồng hồ chuyển đổi và đồng hồ đường dây có nhiệm vụ khác nhau.],
)[
  #set text(size: 10.6pt)
  #let step4(body) = block(
    width: 100%,
    height: 35pt,
    inset: 2pt,
    stroke: 0.5pt + blue,
    fill: tint,
  )[#align(center + horizon)[#body]]
  #grid(
    columns: (1fr, auto, 1.1fr, auto, 1.4fr, auto, 1fr),
    align: center + horizon,
    gutter: 4pt,
    step4([Lọc chống\ chồng phổ]),
    [→],
    step4([Lấy mẫu\ và giữ]),
    [→],
    step4([ADC · Lượng tử\ và mã hóa]),
    [→],
    step4([P/S\ Nối tiếp]),
    grid.cell(colspan: 7, block(
      width: 100%,
      inset: 4pt,
      stroke: 0.5pt + linecolor,
    )[#align(
      center,
    )[*Dòng bit PCM* → đường truyền → bộ lặp tái tạo → đầu thu]]),
    step4([S/P\ Song song]),
    [→],
    step4([DAC\ Đổi D/A]),
    [→],
    step4([Mạch giữ\ mức điện áp]),
    [→],
    step4([Lọc thông\ thấp]),
  )
]

Xung lấy mẫu xác định thời điểm đo, đồng hồ chuyển đổi điều khiển ADC, còn đồng hồ đường dây định nhịp phát từng bit. Một mẫu cho $n$ bit nối tiếp, nên khi không có bit phụ, tốc độ bit gấp $n$ lần tốc độ lấy mẫu.

*Lấy mẫu* (_sampling_) rời rạc hóa thời gian. Phần lớn năng lượng thoại nằm từ khoảng 200–300 Hz đến 3 300–3 400 Hz. Khi tính kênh thoại chuẩn, bài giảng chọn giới hạn trên $B=4 "kHz"$. Với tín hiệu băng gốc giới hạn ở $B$, tốc độ Nyquist là $R_N=2 B$. Gọi $R_A=f_s$ là số mẫu mỗi giây và $T_s$ là chu kỳ lấy mẫu.
$ T_s=1/f_s, quad f_s=2 B (1+p/100) quad "khi lấy cao hơn Nyquist " p %. $

Nếu $f_s<2 B$, các bản sao phổ có thể chồng lên nhau (_aliasing_). Bộ lọc chống chồng phổ (_anti-aliasing filter_) đặt *trước* bộ lấy mẫu. Điều kiện $f_s>2 B$ ở trang 12 là phía tránh chồng phổ. Khi đề ghi _at the Nyquist rate_, dùng mốc lý tưởng $2 B$ theo ví dụ trang 16. #src[4 · tr. 11–12, 16]

*Lượng tử hóa* (_quantization_) rời rạc hóa biên độ. Với dải đối xứng từ $-m_p$ đến $+m_p$, chia đều thành $L$ khoảng, độ phân giải bằng một bước $Delta v$. Nếu không quá tải và chọn mức giữa mỗi khoảng, sai số lớn nhất bằng nửa bước.
$ Delta v=V_"LSB"=(2 m_p)/L, quad abs(e_q)_max=(Delta v)/2=m_p/L. $

Muốn sai số không vượt quá $epsilon m_p$, cần $L>=1/epsilon$. Chọn số bit nguyên nhỏ nhất $n$ để $2^n>=1/epsilon$, rồi dùng $L=2^n$ và $R_b=n f_s$ (bit/s). Tăng $f_s$ chỉ làm các mẫu dày hơn. Muốn giảm giới hạn sai số ở cùng dải biên độ, phải tăng $L$. Điện áp vượt dải gây méo quá tải (_overload distortion_), khi đó giới hạn nửa bước không còn đúng. #src[4 · tr. 13–17]

#pagebreak(weak: true)
== 4.3. Hai ví dụ trên lớp · Băng thông PCM và mã ADC <t4-3>

*Ví dụ 1. Băng thông tối thiểu cho một kênh và 24 kênh.* Tín hiệu có $B=3 "kHz"$. Lấy mẫu cao hơn Nyquist $33 thin 1/3 %$. Sai số cho phép bằng $0.5%$ biên độ đỉnh. Dữ liệu được mã hóa nhị phân. #src[4 · tr. 15–17]

*1. Tìm số mẫu mỗi giây.* Phần tăng thêm bằng một phần ba tốc độ Nyquist.
$ R_N=2 times 3000=6000, quad R_A=6000 (1+1/3)=8000 "mẫu/s". $

*2. Chọn số bit.* Chia hai vế của $m_p/L <= 0.005 m_p$ cho $m_p>0$.
$ L>=1/0.005=200, quad 2^7=128<200<=256=2^8. $
Vậy phải dùng ít nhất 8 bit/mẫu. Sai số cực đại là $(1/256) times 100% approx 0.391%$ biên độ đỉnh.

*3. Tính băng thông.* Ví dụ dùng truyền nhị phân băng gốc lý tưởng, đạt 2 bit/s trên mỗi hertz. Ký hiệu $C$ trong ví dụ là tốc độ bit PCM.
$ C=8 times 8000=64 000 "bit/s", quad B_T=C/2=32 "kHz". $
Ghép 24 nguồn chưa cộng bit đồng bộ thì $C_M=24 times 64=1536 "kbit/s"$. Băng thông tối thiểu là $1536/2=768 "kHz"$. Một khung T1 thực còn có bit định khung.

*Ví dụ 2. Đổi điện áp thành từ mã có dấu.* Tần số lớn nhất là $4 "kHz"$, ADC 8 bit có dải $-5 "V"$ đến $+5 "V"$. Đầu vào là $+1 "V"$. #src[4 · tr. 18–19]

*a)* Chọn tần số cắt của bộ lọc thông thấp chống chồng phổ lý tưởng tại $4 "kHz"$. Tốc độ Nyquist tương ứng là $8 000$ mẫu/s.

*b)* Theo cách biểu diễn dấu và độ lớn (_sign–magnitude_) ở trang 19, điện áp dương có bit dấu 0. Bảy bit còn lại biểu diễn độ lớn từ 0 đến $2^7-1=127$. Chuẩn hóa theo điện áp đỉnh dương rồi làm tròn.
$ abs(V_"in")/V_"ref" (2^7-1)=1/5 times 127=25.4 approx 25. $
Vì $25=16+8+1$, độ lớn là $0011001$. Ghép bit dấu phía trước, được $00011001$.
#key[Trong Calculate, nhập $1 div 5 times 127$ rồi nhấn =. Làm tròn được 25. Vào MENU → Base-N, chọn DEC, nhập 25, nhấn = rồi BIN. Giữ phần $11001$, thêm hai số 0 ở trái cho đủ bảy bit rồi ghép bit dấu.]

*Đọc đúng quy ước.* Riêng bảng 3 bit ở trang 13 dùng 1 cho số dương và 0 cho số âm. Với độ lớn $11,10,01$, các mã $111,110,101$ ứng với $+3,+2,+1$ và $011,010,001$ ứng với $-3,-2,-1$. Cả $100$ lẫn $000$ đều biểu diễn 0. Khi đề cho bảng ánh xạ, phải dùng chính bảng đó.

#pagebreak(weak: true)
== 4.4. Ghép kênh · Phân biệt tần số, thời gian, mã và bước sóng <t4-4>

*Ghép kênh* (_multiplexing_) cho phép nhiều nguồn cùng dùng một đường truyền đến các đích tương ứng. Bộ ghép (MUX) kết hợp các đầu vào. Bộ tách (DEMUX) dựa vào cách phân chia tài nguyên để trả dữ liệu về đúng kênh. Các ví dụ về môi trường truyền gồm đôi dây, cáp đồng trục, vi ba mặt đất, vi ba vệ tinh và cáp quang. #src[4 · tr. 20–24]

#tab(
  [Dấu hiệu nhận dạng khi đề chỉ mô tả cách chia tài nguyên],
  (0.95fr, 1.2fr),
  [Thuật ngữ trong đề],
  [Căn cứ tách các nguồn],
  [FDM · Frequency-Division Multiplexing],
  [Các dải tần khác nhau. Giữa hai dải kề nhau có thể có dải bảo vệ (_guard band_).],
  [TDM · Time-Division Multiplexing],
  [Các khe thời gian (_time slots_) nối tiếp. Có thể chừa thời gian bảo vệ (_guard time_).],
  [CDM · Code-Division Multiplexing],
  [Mỗi nguồn được phân biệt bằng mã.],
  [WDM · Wavelength-Division Multiplexing],
  [Các kênh quang dùng các bước sóng khác nhau.],
)

*FDM.* Xếp $N$ dải kênh, mỗi dải rộng $B_c$, theo thứ tự tần số. Nếu giữa hai dải kề nhau có một khoảng bảo vệ rộng $B_g$, chỉ có $N-1$ khoảng như vậy. Khi đề không yêu cầu dải bảo vệ ở hai mép ngoài, độ rộng phổ cần dùng là
$ B_"FDM"=N B_c + (N-1) B_g. $

*TDM đồng bộ.* Mỗi khung (_frame_) chứa một lượt các khe theo thứ tự cố định. Sau khe cuối, bộ ghép trở lại nguồn đầu tiên. Gọi $b_i$ là số bit kênh $i$ đóng góp mỗi khung, $b_F$ là số bit phụ mỗi khung, $N_F$ là tổng số bit trong khung, $F$ là số khung mỗi giây. #src[4 · tr. 23–27, 31–36]
$ N_F=sum_(i=1)^N b_i+b_F, quad T_F=1/F, quad R_i=b_i F, quad R_"line"=N_F F. $

Các nguồn dùng chung tốc độ khung $F$. Để kiểm tra, lấy tốc độ bit của từng nguồn chia cho số bit nó góp trong một khung. Nếu các thương khác nhau, cách phân bổ khe chưa đúng. Khi không có bit phụ, tốc độ đường dây bằng tổng tốc độ các nguồn.

*Ví dụ kênh thoại DS-0.* Lấy $8 000$ mẫu/s, mỗi mẫu 8 bit, được $8 000 times 8=64 000$ bit/s. Khi mỗi kênh góp một mẫu mỗi khung, $F=8 000$ khung/s và $T_F=1/8000 "s"=125 "µs"$. Mỗi kênh được lấy mẫu đúng một lần trong khung, tại thời điểm của khe tương ứng. #src[4 · tr. 25–27, 32]

Hai kênh cho 16 bit/khung và $16 times 8 000=128 "kbit/s"$. Với $N$ kênh, mỗi khung có $8 N$ bit và tốc độ ghép là $64 N$ kbit/s. Chẳng hạn, 32 khe cho 256 bit/khung và $2.048 "Mbit/s"$. Với mỗi nhịp phát một bit, đồng hồ đường dây tương ứng là $2.048 "MHz"$.

*Nhận dạng đồng hồ trên sơ đồ DS-0.* Ở trang 25, xung lấy mẫu là $8 "kHz"$, đồng hồ chuyển đổi ghi $1.536 "MHz"$ và đồng hồ phát nối tiếp ghi $64 "kHz"$. Khi tính tốc độ luồng đơn, lấy số mẫu mỗi giây nhân với độ dài từ mã.

#pagebreak(weak: true)
=== Nhìn thiết bị và xác định đại lượng dùng để ghép kênh <v4-1>

Đọc cụm danh từ trong câu hỏi trước khi nhìn hình. Đôi dây, sợi quang và liên kết vô tuyến là *môi trường truyền* (_transmission medium_). FDM, TDM, CDM và WDM lại mô tả cách phân chia tài nguyên trên đường truyền. #src[4 · tr. 4, 21–24]

#fig(
  [Hai ví dụ về tuyến truyền. Trái là bảng đấu nối quang, phải là anten của trạm mặt đất Raisting. Ảnh P. Finnegan và R. Bartz.],
)[
  #grid(
    columns: (1.2fr, 1fr),
    gutter: 6pt,
    align: horizon,
    image(
      "assets/25.jpg",
      width: 100%,
      alt: "Bảng đấu nối quang giữa các tòa nhà",
    ),
    image(
      "assets/sat.jpg",
      width: 100%,
      alt: "Anten parabol trạm mặt đất Raisting",
    ),
  )
]

Cụm “each user is assigned a time slot” xác định TDM, dù tín hiệu đi qua cáp hay qua vệ tinh. Nếu mỗi người dùng có một dải tần riêng thì chọn FDM. Nếu câu hỏi chỉ cho ảnh đường truyền thì chưa đủ dữ kiện để chọn một trong hai.

#fig(
  [Phân biệt màu nhận diện sợi và bước sóng mang tín hiệu. Trái là các sợi riêng, phải là cặp mô-đun quang hai chiều. Ảnh Cjp24 và OUSENT.],
)[
  #grid(
    columns: (1fr, 1fr),
    gutter: 6pt,
    align: horizon,
    image(
      "assets/02.jpg",
      width: 100%,
      alt: "Mười hai sợi quang có lớp nhận diện màu khác nhau",
    ),
    image(
      "assets/10.jpg",
      width: 100%,
      alt: "Cặp mô-đun thu phát quang hai chiều",
    ),
  )
]

Màu lớp bọc giúp phân biệt các sợi vật lý. Dấu hiệu của WDM là các luồng dùng *những bước sóng khác nhau trên cùng sợi*. Ở sơ đồ phát và thu quang, hãy tìm nơi ghép các bước sóng trước khi truyền và nơi tách chúng phía thu. Nếu câu hỏi mô tả một nguồn sáng thay đổi giữa bật và tắt theo từng bit thì đại lượng được hỏi là cách điều chế OOK của Bài 6.

#pagebreak(weak: true)
== 4.5. T1 và E1 · Tốc độ hữu ích, định khung và báo hiệu <t4-5>

*Hệ thống tải ba số* (_digital carrier system_) biểu diễn thông tin bằng các xung số. T1 của Bell/AT&T dùng PCM–TDM ở Bắc Mỹ, được bài giảng liên hệ với khuyến nghị G.733 của CCITT (ITU-T). DS-1 chỉ luồng số mức 1 đưa vào bộ phát đường dây T1. Kết nối vật lý dùng hai đôi dây đồng xoắn cân bằng, một đôi phát và một đôi thu để hoạt động song công toàn phần (_full duplex_). Đầu cuối phía thuê bao (CPE) thường dùng cổng RJ-48C. #src[4 · tr. 28–33]

#fig(
  [Cấu trúc một khung T1 và một khung E1 có báo hiệu CAS. Các khối được nhóm theo chức năng, không theo tỉ lệ độ dài.],
)[
  #set text(10.5pt)
  #let band4(content, mark: false) = block(
    width: 100%,
    inset: (x: 2pt, y: 6pt),
    stroke: 0.45pt + ink,
    fill: if mark { tint } else { white },
  )[#align(center)[#content]]
  #grid(
    columns: (2.3cm, 1fr),
    gutter: 5pt,
    align: left + horizon,
    [*T1* \ 193 bit],
    grid(
      columns: (0.6fr, 1fr, 1fr, 1.4fr, 1fr),
      band4([*F* \ 1 bit], mark: true),
      band4([Kênh 1 \ 8 bit]),
      band4([Kênh 2 \ 8 bit]),
      band4([Kênh 3–23 \ 168 bit]),
      band4([Kênh 24 \ 8 bit]),
    ),

    [*E1* \ 256 bit],
    grid(
      columns: (1fr, 1.35fr, 1fr, 1.35fr),
      band4([*TS0* \ Đồng bộ], mark: true),
      band4([TS1–15 \ 15 kênh]),
      band4([*TS16* \ CAS], mark: true),
      band4([TS17–31 \ 15 kênh]),
    ),
  )
]

*T1.* Bộ ghép đọc lần lượt 24 bộ đệm. Trước khi định khung, mỗi khung có $24 times 8=192$ bit, tương ứng $192 times 8000=1.536 "Mbit/s"$. Thêm *một bit định khung* (_framing bit_) cho cả khung, ta có
$ R_"T1"=(24 times 8+1) times 8000=1 544 000 "bit/s". $

Bộ thu tập hợp các bit F để nhận ra ranh giới khung, đồng bộ mẫu và nhận dạng chuỗi nhiều khung. Kênh định khung chiếm $1 times 8 000=8 "kbit/s"$ trên toàn đường. #src[4 · tr. 34–36]

*D1, phiên bản T1 đời đầu.* Trong mỗi khe, bit có trọng số thấp nhất (LSB) làm bit báo hiệu S (_in-band signaling_). Bảy bit thoại cho $7 times 8=56 "kbit/s"$ và một bit S cho $8 "kbit/s"$ *trên từng kênh*. Bit S báo trạng thái nhấc, gác máy, nhấn nhả móc máy (_flash hook_), quay số bằng xung và đổ chuông. Dãy F lặp $1010…$ dễ nhầm với dữ liệu. D1 chưa dùng siêu khung (SF) hoặc siêu khung mở rộng (ESF). #src[4 · tr. 37–38]

*E1.* Hệ thống phổ biến tại châu Âu có 32 khe, mỗi khe 8 bit. TS0 dành cho đồng bộ, cảnh báo và sử dụng quốc tế. TS16 dành cho báo hiệu gắn với kênh (CAS, _Channel Associated Signaling_). Ba mươi khe còn lại giữ trọn 8 bit dữ liệu, không phải trích bit trong từng khe để báo hiệu (_bit robbing_). #src[4 · tr. 39–42]
$
  R_"E1"=32 times 8 times 8000=2.048 "Mbit/s", quad R_"data"=30 times 64=1920 "kbit/s".
$

Mỗi khung dài $125 "µs"$. Một đa khung (_multiframe_) gồm 16 khung đánh số từ 0 đến 15, kéo dài $16 times 125=2000 "µs"=2 "ms"$.

#key[Nhập $(24 times 8+1) times 8000$ rồi nhấn = để tính T1. Với E1, thay số bit trong ngoặc bằng $32 times 8$. Chia mỗi kết quả cho $10^6$ để đổi bit/s sang Mbit/s.]

#pagebreak(weak: true)
== 4.6. Báo hiệu · Cuộc gọi nội hạt và liên tổng đài <t4-6>

Báo hiệu (_signaling_) giúp thiết lập, giám sát và giải phóng cuộc gọi. Trong cuộc gọi nội hạt ở hình trang 44, hai thuê bao cùng nối với một tổng đài. Gọi A là bên gọi và B là bên được gọi. #src[4 · tr. 43–45]

#tab(
  [Trình tự gọi nội hạt và hướng của từng tín hiệu],
  (0.78fr, 1.25fr, 1.65fr),
  [Giai đoạn],
  [Hướng truyền],
  [Sự kiện],
  [Khởi đầu],
  [A → tổng đài],
  [Nhấc máy (_off hook_).],
  [Chờ quay số],
  [Tổng đài → A],
  [Âm mời quay số (_dial tone_).],
  [Định tuyến],
  [A → tổng đài],
  [Gửi lần lượt các chữ số (_digits_).],
  [Gọi B],
  [Tổng đài → B \ Tổng đài → A],
  [Chuông ở B (_ringing tone_). \ Hồi âm chuông ở A (_ringback tone_).],
  [Trả lời],
  [B → tổng đài],
  [B nhấc máy. Hai bên đàm thoại.],
  [Kết thúc],
  [A và B → tổng đài],
  [Gác máy (_on hook_), giải phóng kết nối.],
)

Với cuộc gọi qua trung kế (_trunk call_), tổng đài đi gửi yêu cầu chiếm trung kế (_seize_). Tổng đài đến xác nhận (_seize ACK_), rồi tổng đài đi gửi các chữ số. Trong trình tự ở trang 45, B gác trước nên tổng đài đến gửi _clear back_ về tổng đài đi. Khi A gác, tổng đài đi gửi _clear forward_ về phía B. Dấu hiệu phân biệt hai tín hiệu là hướng truyền giữa hai tổng đài.

== 4.7. Phân cấp TDM · Từ DS-0 đến các luồng bậc cao <t4-7>

*Số kênh* được nhân theo hệ số ghép. *Tốc độ đường dây* còn bao gồm bit phụ, nên không thể chỉ nhân số kênh với 64 kbit/s để suy ra tốc độ danh định. #src[4 · tr. 46–49]

#tab(
  [Phân cấp Bắc Mỹ theo bảng trang 48 và sơ đồ ghép trang 47],
  (0.62fr, 1.05fr, 0.82fr, 0.86fr, 1.6fr),
  [Mức],
  [Ghép từ],
  [Kênh 64 kbit/s],
  [Mbit/s],
  [Môi trường truyền],
  [DS-0],
  [Kênh cơ sở],
  [1],
  [0.064],
  [Đôi dây],
  [DS-1],
  [24 DS-0],
  [24],
  [1.544],
  [Đôi dây],
  [DS-2],
  [4 DS-1],
  [96],
  [6.312],
  [Đôi dây, sợi quang],
  [DS-3],
  [7 DS-2],
  [672],
  [44.736],
  [Đồng trục, vô tuyến, quang],
  [DS-4],
  [6 DS-3],
  [4 032],
  [274.176],
  [Đồng trục, quang],
  [DS-4E],
  [Theo bảng],
  [2 016],
  [139.264],
  [Đồng trục, vô tuyến, quang],
  [DS-5],
  [2 DS-4],
  [8 064],
  [560.160],
  [Đồng trục, quang],
)

*Nhánh châu Âu.* Ghép 30 kênh E0 thành E1. Từ E1, mỗi bậc kế tiếp ghép bốn luồng của bậc trước. Tốc độ E1, E2, E3 và E4 lần lượt bằng $2.048$, $8.448$, $34.368$ và $139.264$ Mbit/s. Riêng đầu ra bậc năm, sơ đồ trang 49 in “DS-5” và $565.148$ Mbit/s. Khi tra số liệu, cần phân biệt sơ đồ này với hàng DS-5 Bắc Mỹ ở trang 48.


#pagebreak(weak: true)
== 4.8. Bài tập chương 4 · Pulse Code Modulation <t4-8>

Đề *Chapter 4 · Pulse Code Modulation*, trang 1–2, gồm chín bài. Trong các phép đổi đơn vị, $1 "kbit/s"=1000 "bit/s"$ và $1 "Mbit/s"=10^6 "bit/s"$.

=== Bài 4.1 · Tốc độ PCM nhỏ nhất cho tín hiệu âm thanh <p4-1>

Âm thanh rộng $15 "kHz"$ được lượng tử đều với 1 024 mức rồi truyền theo thời gian thực. Đề hỏi _minimum permissible bit rate_ và ghi _no overheads_, tức là chỉ tính các bit biểu diễn mẫu.

*1. Chọn tốc độ lấy mẫu nhỏ nhất.* Không có yêu cầu lấy mẫu cao hơn Nyquist nên lấy
$ f_s=R_N=2 B=2 times 15 000=30 000 "mẫu/s". $

*2. Tìm độ dài từ mã.* Mỗi từ mã phải phân biệt được 1 024 mức. Vì $2^9=512$ và $2^10=1024$, cần $n=log_2 1024=10$ bit/mẫu.

*3. Tính tốc độ đường truyền.* Mỗi giây phát 30 000 từ mã, mỗi từ có 10 bit.
$ R_b=n f_s=10 times 30 000=300 000 "bit/s". $
#ans[Tốc độ tối thiểu là *300 kbit/s*. Giá trị 30 000 là số mẫu mỗi giây.]
#key[Trong Calculate, nhập $log(1024) div log(2)$ rồi nhấn =. Màn hình hiện 10. Nhấn tiếp $times 2 times 15000$ rồi = để nhân kết quả vừa tính với tốc độ Nyquist.]

=== Bài 4.2 · Dải bảo vệ trong hệ FDM <p4-2>

Ghép 10 kênh thoại rộng $4 "kHz"$ mỗi kênh. Cụm _guard bands of 600 Hz_ cho biết giữa hai kênh liền kề có một dải bảo vệ $600 "Hz"=0.6 "kHz"$.

#fig(
  [Mười dải thoại và chín dải bảo vệ (tô đậm) theo thứ tự tần số tăng dần.],
)[
  #set text(10.5pt)
  #grid(
    columns: ((1fr, 0.15fr) * 9) + (1fr,), align: center + horizon,
    ..range(19).map(i => if calc.even(i) {
      block(
        width: 100%,
        inset: (y: 6pt),
        stroke: 0.45pt + blue,
        fill: tint,
      )[#align(center)[K#(calc.floor(i / 2) + 1)]]
    } else { block(width: 100%, height: 22pt, fill: blue) }),
  )
]

*1. Tính phần dành cho thoại.* Mười kênh chiếm $10 times 4=40 "kHz"$.

*2. Đếm khoảng giữa các kênh.* Từ kênh 1 đến kênh 10 có $10-1=9$ khoảng. Tổng bề rộng dành cho bảo vệ là $9 times 0.6=5.4 "kHz"$.

*3. Cộng hai phần.* Đề không đặt thêm dải bảo vệ ở ngoài kênh đầu và kênh cuối.
$ B_"FDM"=10 times 4+(10-1) times 0.6=45.4 "kHz". $
#ans[Cần *45.4 kHz*, tương đương *45 400 Hz*. Giá trị 46 kHz ứng với việc đếm thừa một dải bảo vệ.]
#key[Để tránh trộn Hz và kHz, nhập $10 times 4000 + 9 times 600$ rồi nhấn =. Chia cho 1000 để đổi sang kHz.]

#pagebreak(weak: true)
=== Bài 4.3 · ASCII và bit chẵn lẻ <p4-3>

Bảng ASCII (_American Standard Code for Information Interchange_) có 128 ký tự. Máy tính tạo 100 000 ký tự/s. Đề đòi hỏi mã nhị phân độ dài cố định.

*a) Số bit trên ký tự.* Sáu bit cho $2^6=64$ tổ hợp, chưa đủ. Bảy bit cho $2^7=128$ tổ hợp, vừa đủ để mỗi ký tự có một mã riêng. Do đó $n=log_2 128=7$ bit/ký tự.

*b) Tốc độ bit.* Nhân số ký tự trong một giây với số bit của mỗi ký tự.
$ R_b=100 000 times 7=700 000 "bit/s"=700 "kbit/s". $

*c) Khi thêm một bit chẵn lẻ* (_parity bit_) *cho mỗi ký tự.* Một bit bị đảo sẽ làm thay đổi tính chẵn lẻ của số bit 1. Máy thu phát hiện được lỗi đơn này nhưng chưa xác định được vị trí sai. Bảy bit ký tự vẫn giữ nguyên. Mỗi từ mã truyền đi dài $7+1=8$ bit, nên
$ R'_b=100 000 times 8=800 000 "bit/s"=800 "kbit/s". $
#ans[Không có parity, cần *7 bit/ký tự* và *700 kbit/s*. Khi thêm parity, cần *8 bit/ký tự* và *800 kbit/s*. Phần tăng đúng bằng một bit cho mỗi ký tự, tức 100 kbit/s.]

#key[Nhập $log(128) div log(2)$ rồi = để tìm số bit. Lần lượt nhân 7 và 8 với 100000, sau đó chia từng tốc độ cho 1000 để đọc theo kbit/s.]

=== Bài 4.4 · Âm thanh CD ở hai tốc độ lấy mẫu <p4-4>

Tín hiệu âm thanh có $B=15 "kHz"$, lượng tử đều với $L=65 536$ mức. Cần tính cho một tín hiệu ở tốc độ Nyquist rồi thay bằng 44 100 mẫu/s.

*a) Số bit trên mẫu.* Giải $2^n=65 536$. Do $2^8=256$ và $256 times 256=65 536$, suy ra $n=16$ bit/mẫu.

*b) Tốc độ tại Nyquist.* Ở giới hạn lý tưởng, mỗi giây lấy $2 times 15 000=30 000$ mẫu. Mỗi mẫu được mã hóa bằng 16 bit.
$ R_(b,N)=30 000 times 16=480 000 "bit/s"=480 "kbit/s". $

*c) Tốc độ với tần số lấy mẫu thực tế của CD.* Dùng $f_s=44 100$ mẫu/s. Thay $2 B$ bằng tốc độ này, giữ nguyên 16 bit/mẫu.
$ R_(b,A)=44 100 times 16=705 600 "bit/s"=705.6 "kbit/s". $
#ans[*16 bit/mẫu* cho cả hai trường hợp. Tốc độ tăng từ *480* lên *705.6 kbit/s* cho một kênh. Đề chỉ nêu một tín hiệu nên không nhân đôi theo giả thiết stereo.]
#key[Nhập $log(65536) div log(2)$ rồi nhấn = để được 16. Lần lượt tính $30000 times 16$ và $44100 times 16$. Kiểm tra tỉ số $705600 div 480000=1.47$ bằng đúng tỉ số hai tốc độ lấy mẫu.]

#pagebreak(weak: true)
=== Bài 4.5 · Số hóa tín hiệu truyền hình <p4-5>

Tín hiệu truyền hình cả hình lẫn tiếng có $B=4.5 "MHz"$. Lấy mẫu cao hơn Nyquist $20%$, lượng tử hóa thành 1 024 mức rồi mã hóa nhị phân.

*a) Tốc độ lấy mẫu.* Trước hết tìm tốc độ Nyquist cho toàn tín hiệu. _20% above_ nghĩa là giữ nguyên tốc độ gốc và cộng thêm 20% của chính tốc độ đó.
$ R_N=2 times 4.5 times 10^6=9 times 10^6 "mẫu/s". $
$ R_A=(1+20/100) R_N=1.2 times 9 times 10^6=10.8 times 10^6 "mẫu/s". $

*b) Số xung nhị phân cho một mẫu.* Vì $2^10=1024$, độ dài từ mã bằng $n=10$ bit/mẫu.

*c) Tốc độ xung nhị phân* (_binary pulse rate_). Trong bài này, mỗi khoảng xung biểu diễn một bit. Nhân số mẫu trong một giây với số bit mỗi mẫu.
$ R_b=10.8 times 10^6 times 10=108 times 10^6 "bit/s". $
#ans[*10.8 triệu mẫu/s*, *10 bit/mẫu*, *108 Mbit/s*. Tín hiệu đầu vào đã gồm cả hình lẫn tiếng nên chỉ dùng băng thông đã cho một lần.]
#key[Nhập $2 times 4.5 times 1.2$ rồi = để được 10.8. Nhấn tiếp $times 10$ rồi = để được 108. Nhập băng thông theo MHz nên kết quả tính theo Mbit/s.]

=== Bài 4.6 · TDM bốn kênh, mỗi khe một byte <p4-6>

Bốn kênh A, B, C, D cùng phát 200 byte/s. Mỗi khung lấy đúng một byte ở mỗi kênh. Chỉ số dưới chỉ thứ tự byte của từng kênh trên đường truyền.

#fig(
  [Hai khung liên tiếp theo chiều thời gian từ trái sang phải. Mỗi ô mang tám bit.],
)[
  #set text(11pt)
  #grid(
    columns: (1fr, 1fr),
    gutter: 6pt,
    align: center,
    [*Khung 1*], [*Khung 2*],
    ..(1, 2).map(i => grid(
      columns: (1fr,) * 4,
      align: center + horizon,
      stroke: 0.5pt + blue,
      inset: 4pt,
      fill: (x, y) => if calc.even(x) { tint },
      [$A_#i$], [$B_#i$], [$C_#i$], [$D_#i$],
    )),
  )
]

*1. Kích thước.* Mỗi khung chứa $4 times 1=4$ byte, tức $N_F=4 times 8=32$ bit.

*2. Tốc độ và thời gian khung.* Một byte của A nằm trong mỗi khung. Muốn chuyển đủ 200 byte của A trong một giây, phải phát $F=200/1=200$ khung/s. B, C và D cũng vừa đủ số khe. Thời gian phát một khung là $T_F=1/200 "s"=5 "ms"$.

*3. Tốc độ đường truyền.* Mỗi giây mang 200 khung, mỗi khung dài 32 bit.
$ R_"line"=32 times 200=6 400 "bit/s"=6.4 "kbit/s". $
#ans[*4 byte/khung*, *5 ms/khung*, *200 khung/s*, *6.4 kbit/s*. Kiểm tra bằng tổng tốc độ bốn nguồn, $4 times 200 times 8=6400$ bit/s.]
#key[Nhập $1 div 200 times 1000$ rồi = để tính thời gian khung theo ms. Nhập $4 times 8 times 200$ rồi = để tính tốc độ theo bit/s.]

#pagebreak(weak: true)
=== Bài 4.7 · Hai nguồn TDM có tốc độ khác nhau <p4-7>

Kênh A mang 100 kbit/s, kênh B mang 300 kbit/s. Cần tìm khung lặp đồng bộ nhỏ nhất, mỗi khe một bit và không có bit phụ.

*a) Kích thước khung.* Gọi $b_A,b_B$ là số bit từ từng nguồn trong một khung. Vì hai kênh dùng chung $F$, từ $b_A F=100 000$ và $b_B F=300 000$ suy ra
$ b_B/b_A=300000/100000=3. $
Cặp số nguyên dương nhỏ nhất là $b_A=1,b_B=3$. Mỗi khung có $N_F=1+3=4$ bit. Ví dụ, hai khung đầu mang lần lượt $[A_1,B_1,B_2,B_3]$ và $[A_2,B_4,B_5,B_6]$.

*b) Tốc độ khung.* Từ hai kênh, $F=100000/1=300000/3=100 000$ khung/s.

*c) Thời gian khung.* Lấy nghịch đảo tốc độ vừa tính, $T_F=1/100000 "s"=10 "µs"$.

*d) Tốc độ dữ liệu.* Tính $R_"line"=4 times 100 000=400 000 "bit/s"$. Đúng bằng tổng hai đầu vào vì khung không thêm bit phụ.
#ans[*4 bit/khung*, *100 000 khung/s*, *10 µs/khung* và *400 kbit/s*.]
#key[Nhập $300000 div 3$ rồi = để được 100 000. Nhập $1 div "Ans" times 10^6$ rồi = để đổi thời gian khung từ giây sang microgiây.]

=== Bài 4.8 · Năm kênh đo xa có thêm bit đồng bộ <p4-8>

Mỗi kênh đo xa (_telemetry_) rộng 240 Hz. Đề yêu cầu lấy mẫu cao hơn Nyquist ít nhất 20%, sai số không vượt 0.2% biên độ đỉnh, thêm 0.5% số bit cho định khung và đồng bộ.

*1. Tốc độ lấy mẫu tối thiểu.* Từ $R_N=2 times 240=480$ mẫu/s, chọn $f_s=1.2 times 480=576$ mẫu/s.

*2. Số mức và số bit.* Với $epsilon=0.2/100=0.002$, yêu cầu $m_p/L<=0.002 m_p$ dẫn đến $L>=1/0.002=500$. Vì $2^8=256<500<=512=2^9$, cần 9 bit/mẫu. Kiểm tra, $(1/512) times 100% approx 0.1953%<0.2%$.

*3. Ghép kênh.* Mỗi kênh cần $9 times 576=5184$ bit/s. Năm kênh có tổng tốc độ hữu ích $5 times 5184=25 920$ bit/s.

*4. Thêm bit phụ.* Cụm _additional 0.5% extra bits_ tính trên số bit hữu ích. Phần phụ trung bình bằng $25 920 times 0.005=129.6$ bit/s. Vậy
$ R_"line"=25 920 (1+0.005)=26 049.6 "bit/s". $
#ans[*26 049.6 bit/s* là tốc độ trung bình. Nếu đề yêu cầu số nguyên bit/s nhỏ nhất đủ dùng, lấy *26 050 bit/s*.]
#key[Tính $1 div 0.002$ rồi =, được 500. Tính $log(500) div log(2)$ rồi =, được khoảng 8.966. Chọn 9 bit và nhập $5 times 576 times 9 times 1.005$ rồi =.]


#pagebreak(weak: true)
=== Bài 4.9 · Truyền điện tâm đồ từ mười bệnh nhân <p4-9>

Mỗi tín hiệu điện tâm đồ (ECG, _electrocardiogram_) có băng thông 100 Hz. Trung tâm xử lý lấy mẫu, lượng tử hóa và mã hóa nhị phân riêng từng kênh rồi ghép TDM. Sai số cực đại cho phép là 0.25% biên độ đỉnh. Tốc độ lấy mẫu phải đạt ít nhất hai lần tốc độ Nyquist.

#fig(
  [Mỗi lượt ghép mang một từ mã của từng kênh ECG. Bộ tách kênh dựa vào vị trí khe để khôi phục đúng thứ tự.],
)[
  #set text(11pt)
  #let box4(body) = block(
    width: 100%,
    inset: 4pt,
    stroke: 0.5pt + blue,
    fill: tint,
  )[#align(center)[#body]]
  #grid(
    columns: (1fr, auto, 1.1fr, auto, 1.08fr, auto, 1fr),
    align: center + horizon,
    gutter: 4pt,
    box4([10 kênh ECG \ 100 Hz/kênh]),
    [→],
    box4([PCM từng kênh \ 9 bit/mẫu]),
    [→],
    box4([Ghép TDM \ 90 bit/khung]),
    [→],
    box4([Tách kênh \ 10 đầu ra]),
  )
]

*1. Xác định tốc độ lấy mẫu.* Cụm _at least twice the Nyquist rate_ đặt hệ số 2 lên chính tốc độ Nyquist. Lần đầu nhân hai để tìm Nyquist, lần thứ hai để thỏa yêu cầu của đề.
$ R_N=2 times 100=200 "mẫu/s", quad f_s=2 R_N=400 "mẫu/s". $

*2. Xác định số mức.* Đổi giới hạn sai số sang tỉ lệ $epsilon=0.25/100=0.0025$. Với lượng tử đều trên dải đối xứng,
$ m_p/L<=0.0025 m_p quad => quad L>=1/0.0025=400. $

*3. Chọn độ dài từ mã.* Tám bit chỉ có 256 mức. Điều kiện $2^8=256<400<=512=2^9$ dẫn tới $n=9$ bit/mẫu. Tỉ lệ sai số theo đỉnh là $(1/512) times 100% approx 0.1953%$, thấp hơn 0.25%.

*4. Tính tốc độ từng kênh và cả đường truyền.* Mỗi tín hiệu có 400 mẫu/s, mỗi mẫu 9 bit. Không có yêu cầu cộng bit phụ.
$
  R_"ECG"=400 times 9=3600 "bit/s", quad R_"line"=10 times 3600=36 000 "bit/s".
$

*5. Kiểm tra theo cấu trúc khung.* Mỗi khung chứa $10 times 9=90$ bit. Cần 400 khung/s, tức $T_F=1/400 "s"=2.5 "ms"$. Tốc độ khớp với cách cộng các nguồn, $90 times 400=36 000$ bit/s.
#ans[*36 kbit/s* cho mười kênh. Kết quả 18 kbit/s chỉ lấy mẫu ở tốc độ Nyquist và bỏ sót từ _twice_.]
#key[Tính $100 div 0.25$ rồi = để được 400 mức tối thiểu. Nhập $log(400) div log(2)$ rồi = để được khoảng 8.644, lấy 9 bit. Tính $10 times 2 times 2 times 100 times 9$ rồi =. Đổi 36 000 bit/s sang 36 kbit/s.]

// 5 · Basic Digital Baseband Modulations

#let plot5(ht, paint) = layout(sa => {
  let u = sa.width / 440
  let ink5 = rgb("#102133")
  let green5 = rgb("#10566b")
  let pt5(x, y) = (x * u, y * u)
  let seg(x, y, xx, yy, s: 0.55pt + ink5) = place(top + left, line(
    start: pt5(x, y),
    end: pt5(xx, yy),
    stroke: s,
  ))
  let put(x, y, msg, w: 46) = place(
    top + left,
    dx: (x - w / 2) * u,
    dy: (y - 7.5) * u,
    box(width: w * u, height: 15 * u)[#align(center + horizon)[#msg]],
  )
  let dot(x, y, open: false) = place(
    top + left,
    dx: (x - 2.4) * u,
    dy: (y - 2.4) * u,
    circle(radius: 2.4 * u, stroke: .75pt + green5, fill: if open {
      white
    } else { green5 }),
  )
  let trace(x, xx, f, s: 1.1pt + green5, steps: 150) = {
    let li = range(steps + 1).map(i => {
      let t = x + (xx - x) * i / steps
      if i == 0 { curve.move(pt5(t, f(t))) } else { curve.line(pt5(t, f(t))) }
    })
    place(top + left, curve(..li, stroke: s))
  }
  block(width: 100%, height: ht * u, breakable: false, above: 0pt, below: 0pt, {
    set text(size: 10.5pt)
    set par(first-line-indent: 0pt, justify: false, leading: 0pt, spacing: 0pt)
    paint(seg, put, dot, trace)
  })
})

= 5 · Điều chế số băng gốc <l5>

== 5.1. Năng lượng, công suất và nhiễu <t5-1>

*Energy hay power?* Hãy xác định khoảng mà tín hiệu khác 0 trước khi tích phân. Một chu kỳ hình sin được cắt ra làm xung có năng lượng hữu hạn. Nếu lặp chu kỳ ấy mãi, tổng năng lượng tăng không giới hạn nhưng công suất trung bình vẫn hữu hạn. #src[5 · tr. 3–7]

Dạng sóng thu $y(t) = x(t) + n(t)$ gồm tín hiệu mang tin (_signal_) và thành phần không mong muốn (_noise_). Giá trị một chiều (DC) là trung bình theo thời gian. Phổ biên độ và phổ pha mô tả độ lớn và pha theo tần số. Mật độ phổ công suất (_power spectral density_, PSD) cho biết sự phân bố công suất theo tần số, còn băng thông (_bandwidth_) cho biết độ rộng dải tần đang xét.

Với điện trở chuẩn $R = 1 thin Omega$, dùng bình phương môđun cho cả tín hiệu thực lẫn phức. Giá trị hiệu dụng (_root mean square_, RMS) bằng $sqrt(P)$. Ký hiệu $T_o$ là độ dài cửa sổ quan sát đối xứng, phân biệt với chu kỳ ký hiệu $T$.
$
  E = integral_(-infinity)^infinity abs(x(t))^2 dif t, quad
  P = lim_(T_o -> infinity) 1/T_o integral_(-T_o/2)^(T_o/2) abs(x(t))^2 dif t.
$

Khi tính $P$, lấy tích phân trên cửa sổ hữu hạn rồi chia cho $T_o$ trước khi lấy giới hạn. Nếu tích phân ngay trên cả trục thời gian, phép chia có thể dẫn đến dạng vô định. Bài 5.2 minh họa vì sao vị trí của cửa sổ quan trọng với hàm bước.

#tab(
  [Phân loại theo định nghĩa năng lượng và công suất chuẩn hóa],
  (1.15fr, .75fr, 1.4fr),
  [Loại tín hiệu],
  [Điều kiện],
  [Dấu hiệu để kiểm tra],
  [Năng lượng (_energy_)],
  [$0 < E < infinity$],
  [$P = 0$. Ví dụ, một xung hữu hạn, khác không.],
  [Công suất (_power_)],
  [$0 < P < infinity$],
  [$E = infinity$. Ví dụ, sóng hình sin tuần hoàn khác không.],
  [Không thuộc hai loại],
  [$E = infinity$, $P = 0$],
  [Đây là một trường hợp. Tín hiệu bằng không cũng không thuộc hai loại.],
)

== 5.2. Biến ngẫu nhiên, phân phối và mômen <t5-2>

*Relative frequency.* Nếu biến cố $A$ xuất hiện $n_A$ lần trong $n$ phép thử, tần suất là $n_A/n$. Với nhiều phép thử độc lập cùng điều kiện, tần suất tiến gần $P(A)$, với $0 <= P(A) <= 1$. Biến cố bất khả có xác suất 0, biến cố chắc chắn có xác suất 1. #src[5 · tr. 8–17]

*Biến ngẫu nhiên* (_random variable_, RV) $X$ gán một số cho mỗi kết quả của phép thử. Biến rời rạc (_discrete_) có $p_i=P(X=x_i)$ và $sum_i p_i=1$.

Với biến liên tục (_continuous_) có mật độ $f_X(x)$, xác suất trên một khoảng bằng diện tích dưới đường mật độ trong khoảng ấy. Tại một điểm riêng lẻ, $P(X=x)=0$.

*CDF và PDF.* Hàm phân phối tích lũy (_cumulative distribution function_) $F_X(a)=P(X<=a)$ không giảm, tiến từ 0 đến 1. Với biến rời rạc, độ cao bước nhảy tại $x_i$ bằng $p_i$. Với biến liên tục, mật độ xác suất (_probability density function_) thỏa
$
  f_X(x) = (dif F_X(x))/(dif x) >= 0, quad
  integral_(-infinity)^infinity f_X(x) dif x = 1, quad F_X(a) = integral_(-infinity)^a f_X(x) dif x.
$
Khi đề yêu cầu xác suất trong khoảng, trừ hai giá trị tích lũy. Chú ý dấu bằng ở đầu phải nếu $X$ rời rạc.
$ P(a < X <= b) = F_X(b) - F_X(a), quad P(X > b) = 1 - F_X(b). $

*Ví dụ trên slide.* Bốn biến cố $A,B,C,D$ lần lượt cho giá trị $3,-2,0,-1$ với xác suất $0.2,0.5,0.1,0.2$. Xếp theo giá trị tăng dần rồi cộng dồn.
#tab(
  [Từ xác suất từng giá trị đến xác suất tích lũy],
  (1.8fr, 1fr, 1fr, 1fr, 1fr),
  [Biến cố],
  [$B$],
  [$D$],
  [$C$],
  [$A$],
  [Giá trị $x_i$],
  [$-2$],
  [$-1$],
  [$0$],
  [$3$],
  [$P(X=x_i)$],
  [$0.5$],
  [$0.2$],
  [$0.1$],
  [$0.2$],
  [$F_X(x_i)$],
  [$0.5$],
  [$0.7$],
  [$0.8$],
  [$1$],
)
Chẳng hạn $P(-2<X<=0)=0.8-0.5=0.3$. Nếu kể luôn $-2$, phải cộng thêm $0.5$. Trong ví dụ liên tục ở trang 13, mật độ bằng $0.5$ trên $[-1,1]$ và bằng 0 ngoài đoạn. Với $-1<=a<=1$, diện tích hình chữ nhật cho $F_X(a)=(a+1)/2$.

*Kỳ vọng và mômen.* Với $Y=h(X)$, trung bình thống kê (_ensemble average_) là tổng hoặc tích phân có trọng số. Mômen bậc $r$ quanh $x_0$ ứng với $h(X)=(X-x_0)^r$.
$
  E[h(X)] = cases(
    sum_i h(x_i)p_i & quad "khi rời rạc",
    integral_(-infinity)^infinity h(x) f_X(x) dif x & quad "khi liên tục".
  )
$

Trung bình (_mean_) là mômen bậc một quanh gốc. Phương sai (_variance_) là mômen bậc hai quanh trung bình. Độ lệch chuẩn (_standard deviation_) cùng đơn vị với $X$.
$ m = E[X], quad sigma^2=E[(X-m)^2]=E[X^2]-m^2, quad sigma=sqrt(sigma^2). $
Dùng bốn giá trị trong bảng trên để kiểm tra thứ tự tính.
$
        m & = (-2)(0.5) + (-1)(0.2) + 0(0.1) + 3(0.2) = -0.6, \
   E[X^2] & = 4(0.5) + 1(0.2) + 0(0.1) + 9(0.2) = 4, \
  sigma^2 & = 4 - (-0.6)^2 = 3.64, quad sigma = sqrt(3.64) approx 1.908.
$

== 5.3. Phân phối Gauss và hàm đuôi Q <t5-3>

Với $X tilde cal(N)(m,sigma^2)$, tâm đối xứng của mật độ chuẩn (_Gaussian_ hay _normal_) là $m$. Khi $sigma$ tăng, đỉnh hạ thấp và đường cong trải rộng, diện tích vẫn bằng 1. #src[5 · tr. 18–20]
$ f_X(x) = 1/(sigma sqrt(2 pi)) exp(- (x-m)^2/(2 sigma^2)), quad sigma > 0. $

Hàm $Q(z)$ là diện tích *bên phải* mốc $z$ của phân phối chuẩn tắc. Để tính đuôi trái, đặt $y=(m-x)/sigma$ như trong bài giảng. Khi $x$ đi từ $-infinity$ đến $a$, $y$ đi từ $+infinity$ xuống $(m-a)/sigma$. Đổi thứ tự cận để khử dấu âm do $dif x=-sigma dif y$.
$
     Q(z) & = 1/sqrt(2 pi) integral_z^infinity e^(-u^2/2) dif u, quad Q(0)=1/2, \
  P(X<=a) & = Q((m-a)/sigma), quad P(X>=a)= Q((a-m)/sigma).
$

#ans[Do tính đối xứng, $Q(-z)=1-Q(z)$. Nếu ngưỡng thấp hơn trung bình, phần bên phải có diện tích lớn hơn $0.5$. Khi đề cho $sigma^2$, lấy căn trước khi chuẩn hóa hoặc nhập máy.]
== 5.4. Bộ thu tương quan, ngưỡng quyết định và BER <t5-4>

*Hai bước của bộ thu.* Dạng sóng phát $s_i(t)$ qua kênh có đáp ứng xung $h_c(t)$ cho $r(t)=s_i(t) ast h_c(t)+n(t)$, với $ast$ chỉ phép chập. Nếu kênh không gây méo, $r(t)=s_i(t)+n(t)$. Nhiễu trắng Gauss cộng (_additive white Gaussian noise_, AWGN) độc lập với dữ liệu, trung bình bằng 0 và có PSD hai phía bằng $N_0/2$. #src[5 · tr. 21–27, 35–40]

Trước hết, chuyển dạng sóng thành một mẫu (_demodulate and sample_). Tín hiệu dải thông cần hạ tần. Bộ lọc thu và bộ cân bằng, nếu có, tạo tín hiệu băng gốc và hạn chế giao thoa giữa các ký hiệu. Tiếp theo, so sánh mẫu $z(T)$ với ngưỡng $gamma_0$ để quyết định bit (_detect_). Với hai bit đồng xác suất, nhiễu Gauss có cùng phương sai ở hai giả thuyết và không có ISI tại lúc lấy mẫu, ngưỡng tối ưu nằm giữa hai trung bình $a_0,a_1$.
$
  a_i=E[z(T) ∣ H_i], quad gamma_0 = (a_0+a_1)/2, quad
  hat(b) = cases(1 & quad z(T)>gamma_0, 0 & quad z(T)<gamma_0.)
$

Ký hiệu $H_i$ nghĩa là đã phát bit $i$. Xác suất rơi đúng ngưỡng bằng 0 trong mô hình liên tục. Khi mẫu nhận là $a_i+n_z$, mật độ có điều kiện chính là mật độ nhiễu dịch đi $a_i$. Hai phần đuôi vượt qua ngưỡng theo chiều sai cho xác suất lỗi có điều kiện.

#fig(
  [Hai mật độ của mẫu thu. Các vạch dưới đuôi đường cong chỉ phần quyết định sai.],
)[
  #plot5(113, (s, t, d, c) => {
    let h(m, x) = 91 - 69 * calc.exp(-0.5 * calc.pow((x - m) / 46, 2))
    s(12, 91, 425, 91)
    for m in (161, 279) {
      for j in range(1, 74, step: 3) {
        let x = if m == 161 { 220 + j } else { 220 - j }
        s(x, 91, x, h(m, x), s: .8pt + luma(55%))
      }
      s(m, 91, m, 21, s: (paint: luma(52%), dash: "dashed", thickness: .5pt))
      c(
        14,
        425,
        x => h(m, x),
        s: if m == 161 { 1.15pt + rgb("#10566b") } else { 1.15pt + black },
      )
    }
    s(220, 91, 220, 15, s: (paint: black, thickness: .8pt, dash: "dashed"))
    t(161, 10, [$f_(z ∣ H_0)$], w: 80)
    t(279, 10, [$f_(z ∣ H_1)$], w: 80)
    t(161, 103, [$a_0$])
    t(220, 103, [$gamma_0$])
    t(279, 103, [$a_1$])
    t(418, 103, [$z$], w: 25)
  })
]

*Đơn cực (binary unipolar).* Trong mỗi khoảng $0<=t<=T$, bit 1 dùng $s_1(t)=A$, bit 0 dùng $s_0(t)=0$, với $A>0$. Hai tín hiệu trực giao (_orthogonal_) vì tích bằng 0.

Bộ tương quan (_correlator_) nhân tín hiệu nhận với $s_1(t)-s_0(t)=A$ rồi tích phân trong thời gian $T$. #src[5 · tr. 22–27, 38–40]
$
  z(T) & = A integral_0^T r(t) dif t
         = cases(A^2 T + n_z & quad "nếu phát 1", n_z & quad "nếu phát 0",) \
   n_z & = A integral_0^T n(t) dif t, quad
         sigma_z^2 = N_0/2 integral_0^T A^2 dif t = (N_0 A^2 T)/2.
$

Tâm hai cụm mẫu lần lượt là $a_0=0$ và $a_1=A^2 T$. Năng lượng hai dạng sóng là $E_0=0$, $E_1=A^2 T$. Khi hai bit đồng xác suất, $E_b=(E_1+E_0)/2=(A^2 T)/2=gamma_0$. Nếu phát 1, xảy ra lỗi khi mẫu nhỏ hơn ngưỡng. Lấy khoảng cách từ tâm đến ngưỡng chia cho độ lệch chuẩn rồi dùng hàm $Q$.
$
  P(e ∣ H_1) & = Q((a_1-gamma_0)/sigma_z)
               =Q(((A^2 T)/2)/sqrt((N_0 A^2 T)/2))=Q(sqrt(E_b/N_0)), \
         P_b & = 1/2 P(e ∣ H_1)+1/2 P(e ∣ H_0) = Q(sqrt(E_b/N_0)).
$

*Đối cực (binary bipolar, antipodal).* Hai xung đối nhau, $s_1(t)=+A$ và $s_0(t)=-A$. Cả hai có năng lượng $E_b=A^2 T$. Lấy hiệu hai đầu ra tương quan như trong bài giảng. #src[5 · tr. 28–33, 41–44]
$
  z_1 &= integral_0^T r(t) A dif t, quad z_0=integral_0^T r(t)(-A) dif t, \
  z(T) &= z_1-z_0=2A integral_0^T r(t)dif t = cases(+2 E_b + n_z & quad "nếu phát 1", -2 E_b + n_z & quad "nếu phát 0",) \
  n_z &= 2 A integral_0^T n(t) dif t, quad sigma_z^2 = N_0/2 (2A)^2 T = 2N_0 E_b.
$

Hai phân phối $cal(N)(+2 E_b,2N_0 E_b)$ và $cal(N)(-2 E_b,2N_0 E_b)$ đối xứng qua 0. Do đó $gamma_0=0$. Phát 1 mà $z<0$ hoặc phát 0 mà $z>0$ đều là lỗi. Hai xác suất bằng nhau.
$
  P_b = P(e ∣ H_1) = P(e ∣ H_0) = Q((2 E_b)/sqrt(2 N_0 E_b)) = Q(sqrt((2 E_b)/N_0)).
$

#fig(
  [Cùng chuỗi 10011. Bit 0 ứng với mức 0 trong tín hiệu đơn cực và mức âm trong tín hiệu đối cực.],
)[
  #plot5(84, (s, t, d, c) => {
    let st = 1.35pt + rgb("#10566b")
    for j in range(6) {
      let x = 99 + 62 * j
      s(x, 15, x, 82, s: (paint: luma(65%), thickness: .48pt, dash: "dotted"))
      if j < 5 { t(x + 31, 7, [#(1, 0, 0, 1, 1).at(j)], w: 30) }
    }
    for (y, low, tx) in ((35, 0, [Đơn cực]), (65, 12, [Đối cực])) {
      t(37, y - 6, tx, w: 68)
      s(90, y, 420, y)
      t(78, y - 12, [$A$], w: 18)
      t(78, y, [$0$], w: 18)
      if low > 0 { t(78, y + low, [$-A$], w: 21) }
      s(99, y - 12, 161, y - 12, s: st)
      s(161, y - 12, 161, y + low, s: st)
      s(161, y + low, 285, y + low, s: st)
      s(285, y + low, 285, y - 12, s: st)
      s(285, y - 12, 409, y - 12, s: st)
      t(427, y, [$t$], w: 16)
    }
  })
]

#tab(
  [So sánh hai bộ thu theo đúng hệ số khuếch đại của bộ tương quan],
  (1.25fr, 1fr, 1fr),
  [Đại lượng],
  [Đơn cực],
  [Đối cực],
  [Bit 0 và bit 1],
  [$0$ và $A$],
  [$-A$ và $+A$],
  [Năng lượng bit trung bình],
  [$(A^2 T)/2$],
  [$A^2 T$],
  [Ngưỡng trên $z(T)$],
  [$E_b$],
  [$0$],
  [Xác suất lỗi bit $P_b$],
  [$Q(sqrt(E_b/N_0))$],
  [$Q(sqrt(2 E_b/N_0))$],
)

*Đọc đồ thị BER.* Khi tăng $E_b/N_0$ từ 2 lên 8 dB, các cụm mẫu ở đầu ra bộ lọc phối hợp (_matched filter_) tập trung hơn quanh tâm, ít mẫu vượt nhầm ngưỡng hơn. Tại cùng $E_b/N_0$, truyền đối cực cho $P_b$ thấp hơn. Để đạt cùng $P_b$, đơn cực cần tỷ số $E_b/N_0$ lớn gấp đôi, tức chênh $10 log_(10)2 approx 3.01$ dB.

#key[Ví dụ tại $2$ dB, tính $10^(2/10) approx 1.58489$. Vào *Distribution → Normal CD*. Nhập cận dưới $sqrt(1.58489)$ cho đơn cực hoặc $sqrt(2 times 1.58489)$ cho đối cực. Đặt cận trên $10$, $sigma=1$, $mu=0$. Thu được lần lượt $0.10403$ và $0.03751$. Cận trên 10 xấp xỉ $+infinity$ với chuẩn tắc ở độ chính xác này.]
== 5.5. ISI, xung Nyquist và lọc raised-cosine <t5-5>

*Intersymbol interference (ISI).* Một xung sau bộ lọc phát, kênh và bộ lọc thu có thể kéo dài sang các khoảng ký hiệu lân cận. Nếu phần kéo dài còn khác 0 tại lúc quyết định một ký hiệu khác, nó làm lệch mẫu và gây ISI. Chỉ cần triệt phần đóng góp ấy tại các thời điểm lấy mẫu. Các xung vẫn được phép chồng lên nhau giữa hai thời điểm này. #src[5 · tr. 45–50]

*Tiêu chuẩn Nyquist thứ nhất.* Gọi $h(t)$ là đáp ứng xung toàn tuyến, $T=1/R_s$ là chu kỳ ký hiệu. Với đỉnh đã chuẩn hóa, $h(0)=1$ và $h(n T)=0$ cho mọi số nguyên $n!=0$. Vì thế tại $t=T$, xung $h(t)$ bằng 0 trong khi xung kế $h(t-T)$ đạt đỉnh. Điều kiện này không loại bỏ nhiễu cộng.

*Xung lý tưởng.* Phổ chữ nhật cao $T$ trải từ $-1/(2T)$ đến $+1/(2T)$. Băng thông một phía $W_0$ được đo từ 0 đến mép dương. Đáp ứng thời gian là xung sinc chuẩn hóa.
$
  W_0=1/(2T)=R_s/2, quad h(t)=op("sinc")(t/T), quad op("sinc")(u)=(sin(pi u))/(pi u).
$
Lấy giá trị giới hạn $op("sinc")(0)=1$. Xem đồ thị theo đúng tỷ lệ ở Bài 5.7.

*Phổ cosin nâng (raised-cosine, RC).* Ký hiệu $W$ là băng thông một phía sau tạo dạng xung. Băng thông dư (_excess bandwidth_) bằng $W-W_0$. Hệ số cuộn phổ (_roll-off factor_) đo phần dư so với băng thông nhỏ nhất.
$ r=(W-W_0)/W_0, quad 0<=r<=1, quad W=(1+r)W_0. $

Với $r>0$, đoạn phẳng kết thúc tại $2W_0-W=(1-r)W_0$, sau đó phổ giảm trơn về 0 tại $W$. Bài giảng chuẩn hóa độ lợi dải thông bằng 1.
$
  H(f)=cases(
    1 & quad abs(f)<=2W_0-W,
    cos^2[pi/4 (abs(f)+W-2W_0)/(W-W_0)] & quad 2W_0-W<abs(f)<W,
    0 & quad abs(f)>=W.
  )
$
$ h(t)=2W_0 op("sinc")(2W_0 t) (cos[2pi(W-W_0)t])/(1-[4(W-W_0)t]^2). $
Hệ số $2W_0$ làm thay đổi độ cao đỉnh, vẫn giữ các điểm triệt ở $n T$. Nếu tử và mẫu đồng thời bằng 0, dùng giá trị giới hạn trên đường cong liên tục. Khi $r=0$, dùng ngay phổ chữ nhật để tránh chia cho 0 trong công thức đoạn chuyển tiếp.

#fig(
  [Nửa phổ dương của bộ lọc RC. Cùng tốc độ ký hiệu, hệ số cuộn phổ lớn hơn làm dải chuyển tiếp rộng hơn.],
)[
  #plot5(131, (s, t, d, c) => {
    s(32, 100, 425, 100)
    s(32, 100, 32, 7)
    for j in range(5) {
      let x = 32 + 94 * j
      s(x, 100, x, 104)
      if j > 0 {
        s(x, 99, x, 18, s: (paint: luma(70%), thickness: .5pt, dash: "dotted"))
      }
    }
    for (x, b) in (
      (32, [$0$]),
      (126, [$0.5 W_0$]),
      (220, [$W_0$]),
      (314, [$1.5 W_0$]),
      (408, [$2 W_0$]),
    ) {
      t(x, 116, b, w: 55)
    }
    t(15, 18, [$1$], w: 20)
    t(15, 60, [$0.5$], w: 25)
    t(106, 8, [$abs(H(f))$], w: 68)
    t(424, 91, [$f$], w: 18)
    let lg = (paint: black, thickness: .9pt, dash: "dashed")
    let md = (paint: rgb("#10566b"), thickness: 1.15pt)
    let sm = (paint: black, thickness: 1.1pt, dash: "densely-dotted")
    s(32, 18, 220, 18, s: lg)
    s(220, 18, 220, 100, s: lg)
    for (r, st) in ((.5, md), (1, sm)) {
      c(
        32,
        408,
        x => {
          let q = (x - 32) / 188
          if q <= 1 - r { 18 } else if q >= 1 + r { 100 } else {
            100 - 82 * calc.pow(calc.cos(calc.pi / 4 * (q + r - 1) / r), 2)
          }
        },
        s: st,
        steps: 200,
      )
    }
    for (y, st, tx) in (
      (15, lg, [$r=0$]),
      (30, md, [$r=0.5$]),
      (45, sm, [$r=1$]),
    ) {
      s(319, y, 353, y, s: st)
      t(384, y, tx, w: 58)
    }
  })
]

== 5.6. PAM nhiều mức và cách chọn băng thông <t5-6>

*Pulse amplitude modulation.* Ở băng gốc, mỗi ký hiệu chọn một trong $M$ mức biên độ. Khi ghép từng nhóm cố định gồm $k$ bit, có $M=2^k$ từ nhị phân. Ký hiệu $I_M$ trên slide chỉ số bit chứa trong một ký hiệu. Với 4-PAM, một xung mang được hai bit. #src[5 · tr. 50–53, 57–58]
$ k=I_M=log_2 M, quad R_s = R_b/k, quad T=1/R_s. $

*Đọc đúng đơn vị.* $R_b$ tính theo bit/s, $R_s$ tính theo ký hiệu/s hay baud (Bd). Với truyền nhị phân, hai tốc độ có cùng trị số. Ở cùng $R_b$, tăng $M$ làm giảm $R_s$. Nếu giới hạn biên độ không đổi, nhiều mức hơn khiến các mức kề nhau sát hơn.

#tab(
  [Công thức cần chọn theo cụm từ trong đề],
  (1.25fr, 1fr, 1.25fr),
  [Đề hỏi],
  [Biểu thức],
  [Cách đọc],
  [_Minimum Nyquist bandwidth_],
  [$B_min=R_s/2$],
  [Băng gốc, $r=0$.],
  [_One-sided baseband_],
  [$B=(1+r)R_s/2$],
  [Đo từ 0 đến mép phổ dương.],
  [_Passband, DSB_],
  [$B=(1+r)R_s$],
  [Đo từ biên dưới đến biên trên quanh sóng mang.],
  [_Maximum symbol rate_],
  [$R_(s,max)=(2B)/(1+r)$],
  [Với $B$ là băng gốc cho phép.],
  [_Noise-free channel_],
  [$C=2B log_2 M$],
  [Giới hạn Nyquist theo bit/s với $r=0$.],
)

*RRC ở hai đầu.* Hai bộ lọc căn cosin nâng (_root-raised-cosine_) phối hợp tại phần phát và phần thu cho đáp ứng RC toàn tuyến khi kênh lý tưởng. Chỉ tính hệ số $1+r$ một lần. Muốn chọn $M$ nhỏ nhất, viết điều kiện $B_"cần" <= B_"cho phép"$ rồi tìm $k$ nguyên nhỏ nhất thỏa điều kiện, cuối cùng tính lại $R_s$ và $B_"cần"$.

*Ví dụ trong bài giảng.* Với PAM nhị phân $R_b=2400$ bit/s, $k=1$ nên $R_s=2400$ Bd. Băng gốc tối thiểu là $2400/2=1200$ Hz. Nếu băng thông dư bằng 100%, $r=1$ và băng gốc cần $(1+1) times 1200=2400$ Hz. #src[5 · tr. 52–53]

Ở câu b, lời giải trên slide dùng $r=0$ cho yêu cầu _minimum DSB bandwidth_, nên $B_"DSB,min"=(1+0) times 2400=2400$ Hz. Nếu đề yêu cầu *giữ nguyên bộ lọc 100% excess bandwidth* của câu a thì phải giữ $r=1$, khi ấy $B_"DSB"=(1+1) times 2400=4800$ Hz.

== 5.7. Đọc giản đồ mắt <t5-7>

*Eye diagram.* Chia tín hiệu thu thành nhiều đoạn dài một hoặc hai chu kỳ ký hiệu, đồng bộ theo đồng hồ rồi chồng các đoạn lên nhau. Ở thời điểm mắt mở rộng nhất, khoảng cách dọc giữa hai nhóm biên độ lớn nhất. Đặt ngưỡng giữa hai nhóm để có biên chịu nhiễu lớn. #src[5 · tr. 54–58]

#fig(
  [Giản đồ mắt nhị phân minh họa bằng xung RC. Vạch dọc giữa mắt đánh dấu lúc lấy mẫu.],
)[
  #plot5(134, (s, t, d, c) => {
    let pulse(u) = {
      if calc.abs(u) < 0.00001 { 1 } else if (
        calc.abs(calc.abs(u) - 1) < 0.00001
      ) { 0 } else {
        (
          calc.sin(calc.pi * u)
            / (calc.pi * u)
            * calc.cos(calc.pi * u / 2)
            / (1 - u * u)
        )
      }
    }
    let map5(x) = (x - 220) / 168
    let lev(x, pat) = {
      let z = 0
      for (n, p) in pat.enumerate() { z += p * pulse(map5(x) - (n - 2)) }
      64 - 33 * z
    }
    s(33, 64, 406, 64, s: (paint: luma(56%), dash: "dashed", thickness: .55pt))
    for j in range(32) {
      let p = range(5).map(i => (
        2 * calc.rem(calc.floor(j / calc.pow(2, i)), 2) - 1
      ))
      c(52, 388, x => lev(x, p), steps: 84, s: .45pt + rgb("#24556b"))
    }
    for x in (52, 220, 388) {
      s(x, 9, x, 111, s: (paint: black, dash: "dashed", thickness: .55pt))
      for y in (31, 97) { d(x, y) }
    }
    t(52, 122, [$-T$])
    t(220, 122, [Mẫu tại $0$], w: 105)
    t(388, 122, [$T$])
    t(27, 31, [$+A$])
    t(27, 97, [$-A$])
    t(27, 64, [$0$])
    t(133, 121, [Giao mức], w: 76)
    s(133, 112, 136, 67, s: (paint: black, thickness: .5pt, dash: "dotted"))
  })
]


*Độ mở ngang* cho biết khoảng thời gian có thể lấy mẫu với sai lệch nhỏ. Sườn càng dốc tại vị trí quan sát, cùng một sai lệch thời gian càng gây sai lệch biên độ lớn (_sensitivity to timing jitter_). Độ phân tán theo chiều ngang của các điểm cắt mức quyết định phản ánh _level-crossing jitter_. Mắt khép lại là dấu hiệu cần kiểm tra ISI, nhiễu và đồng bộ thời gian.

Ở hình 4-PAM cuối bài giảng, các cặp 11, 01, 10, 00 lần lượt tạo xung dương nhỏ, âm nhỏ, dương lớn, âm lớn. Xung trở về 0 trong mỗi chu kỳ (_return-to-zero_, RZ). Bốn mức tạo ba khoảng mở mắt theo chiều dọc. Khi giải đề, đọc bảng ánh xạ hoặc hình đã cho trước khi gán bit cho mức biên độ.

#pagebreak(weak: true)
=== Từ dạng sóng thu đến đồ thị xác suất lỗi <v5-1>

Trong thực nghiệm, máy hiện sóng giúp quan sát xung tại đầu thu. Muốn đánh giá thời điểm quyết định, cần chồng các đoạn tín hiệu theo cùng chu kỳ ký hiệu. Sau đó xét độ mở dọc tại thời điểm lấy mẫu và độ phân tán của các điểm qua ngưỡng. #src[5 · tr. 41–44, 55–56]

#fig(
  [Bàn đo truyền thông quang. Kết nối nguồn phát ở bên trái và kiểm tra tín hiệu tại bàn đo ở bên phải. Ảnh NiamhTalking90.],
)[
  #grid(
    columns: (1fr, 1fr),
    gutter: 5pt,
    align: horizon,
    image(
      "assets/24.jpg",
      width: 100%,
      alt: "Kết nối nguồn laser với cuộn sợi quang trên bàn đo",
    ),
    image(
      "assets/23.jpg",
      width: 100%,
      alt: "Quan sát thiết bị đo tín hiệu quang",
    ),
  )
]

Giản đồ mắt giúp nhận ra thời điểm nên lấy mẫu. Để tính xác suất sai, cần biết mô hình nhiễu, hai mức tín hiệu và quy tắc quyết định. Đồ thị dưới đây dùng các biểu thức $Q$ của mục 5.4 cho hai bit đồng xác suất và một bộ thu phối hợp.

#fig(
  [BER lý thuyết theo tỉ số năng lượng bit trên mật độ phổ nhiễu. Trục dọc dùng thang lôgarit.],
)[
  #plot5(193, (s, t, d, c) => {
    let yy0 = (
      0.6705977,
      0.6760566,
      0.6816077,
      0.6872528,
      0.6929938,
      0.6988326,
      0.7047709,
      0.7108109,
      0.7169544,
      0.7232036,
      0.7295604,
      0.7360271,
      0.7426058,
      0.7492988,
      0.7561082,
      0.7630365,
      0.7700860,
      0.7772592,
      0.7845584,
      0.7919864,
      0.7995455,
      0.8072386,
      0.8150683,
      0.8230374,
      0.8311487,
      0.8394051,
      0.8478095,
      0.8563651,
      0.8650749,
      0.8739421,
      0.8829698,
      0.8921615,
      0.9015204,
      0.9110501,
      0.9207542,
      0.9306361,
      0.9406996,
      0.9509486,
      0.9613868,
      0.9720183,
      0.9828471,
      0.9938773,
      1.0051132,
      1.0165590,
      1.0282194,
      1.0400986,
      1.0522015,
      1.0645328,
      1.0770972,
      1.0898998,
      1.1029457,
      1.1162400,
      1.1297881,
      1.1435954,
      1.1576674,
      1.1720099,
      1.1866287,
      1.2015297,
      1.2167190,
      1.2322029,
      1.2479877,
      1.2640799,
      1.2804863,
      1.2972137,
      1.3142691,
      1.3316595,
      1.3493924,
      1.3674753,
      1.3859157,
      1.4047215,
      1.4239008,
      1.4434617,
      1.4634127,
      1.4837623,
      1.5045194,
      1.5256930,
      1.5472922,
      1.5693265,
      1.5918055,
      1.6147391,
      1.6381374,
      1.6620107,
      1.6863697,
      1.7112251,
      1.7365879,
      1.7624697,
      1.7888819,
      1.8158364,
      1.8433453,
      1.8714212,
      1.9000766,
      1.9293247,
      1.9591788,
      1.9896525,
      2.0207597,
      2.0525148,
      2.0849323,
      2.1180272,
      2.1518149,
      2.1863109,
      2.2215314,
      2.2574927,
      2.2942116,
      2.3317053,
      2.3699915,
      2.4090880,
      2.4490134,
      2.4897864,
      2.5314264,
      2.5739531,
      2.6173868,
      2.6617481,
      2.7070582,
      2.7533387,
      2.8006118,
      2.8489002,
      2.8982272,
      2.9486164,
      3.0000923,
      3.0526797,
      3.1064040,
    )
    let yy1 = (
      0.8839089,
      0.8931176,
      0.9024940,
      0.9120415,
      0.9217637,
      0.9316642,
      0.9417466,
      0.9520149,
      0.9624729,
      0.9731245,
      0.9839738,
      0.9950250,
      1.0062823,
      1.0177501,
      1.0294327,
      1.0413348,
      1.0534610,
      1.0658160,
      1.0784048,
      1.0912322,
      1.1043035,
      1.1176237,
      1.1311982,
      1.1450325,
      1.1591321,
      1.1735028,
      1.1881503,
      1.2030807,
      1.2183001,
      1.2338147,
      1.2496308,
      1.2657552,
      1.2821943,
      1.2989552,
      1.3160447,
      1.3334701,
      1.3512387,
      1.3693580,
      1.3878356,
      1.4066796,
      1.4258978,
      1.4454985,
      1.4654901,
      1.4858813,
      1.5066809,
      1.5278979,
      1.5495414,
      1.5716211,
      1.5941465,
      1.6171275,
      1.6405742,
      1.6644971,
      1.6889066,
      1.7138138,
      1.7392296,
      1.7651654,
      1.7916329,
      1.8186439,
      1.8462107,
      1.8743457,
      1.9030616,
      1.9323715,
      1.9622887,
      1.9928270,
      2.0240003,
      2.0558229,
      2.0883095,
      2.1214751,
      2.1553349,
      2.1899049,
      2.2252009,
      2.2612394,
      2.2980373,
      2.3356119,
      2.3739806,
      2.4131617,
      2.4531735,
      2.4940349,
      2.5357653,
      2.5783846,
      2.6219128,
      2.6663708,
      2.7117798,
      2.7581615,
      2.8055382,
      2.8539325,
      2.9033678,
      2.9538678,
      3.0054570,
      3.0581603,
      3.1120032,
      3.1670119,
      3.2232132,
      3.2806343,
      3.3393033,
      3.3992488,
      3.4605003,
      3.5230877,
      3.5870418,
      3.6523939,
      3.7191764,
      3.7874221,
      3.8571647,
      3.9284387,
      4.0012795,
      4.0757231,
      4.1518066,
      4.2295677,
      4.3090452,
      4.3902788,
      4.4733089,
      4.5581772,
      4.6449260,
      4.7335988,
      4.8242401,
      4.9168955,
      5.0116116,
      5.1084359,
      5.2074174,
      5.3086059,
      5.4120525,
    )
    for j in range(7) {
      let y = 12 + (145 / 6) * j
      s(41, y, 411, y, s: 0.4pt + linecolor)
      t(19, y, [$10^(#(-j))$], w: 33)
    }
    for j in range(7) {
      let x = 41 + 60 * j
      s(x, 12, x, 157, s: 0.4pt + linecolor)
      t(x, 169, [#(2 * j - 2)], w: 27)
    }
    let yseries(a, x) = (
      12 + (145 / 6) * a.at(calc.clamp(int(calc.round((x - 41) / 3)), 0, 120))
    )
    c(
      41,
      401,
      x => yseries(yy0, x),
      steps: 120,
      s: (paint: ink, thickness: 1.2pt, dash: "dashed"),
    )
    c(41, 401, x => yseries(yy1, x), steps: 120, s: 1.25pt + blue)
    t(342, 33, [Đơn cực], w: 71)
    t(244, 112, [Đối cực], w: 75)
    t(218, 185, [$E_b/N_0$ (dB)], w: 110)
  })
]

*Đọc theo chiều dọc.* Tại 6 dB, đổi ra $gamma=10^(6/10) approx 3.9811$. Tính $Q(sqrt(gamma)) approx 0.0230$ cho tín hiệu đơn cực và $Q(sqrt(2gamma)) approx 0.00239$ cho đối cực. Xác suất nhỏ hơn ứng với đường nằm thấp hơn.

*Đọc theo chiều ngang.* Giữ nguyên BER rồi so hai hoành độ. Nếu cùng đối số của hàm $Q$, tỉ số năng lượng của đơn cực phải bằng hai lần giá trị đối cực, cách nhau khoảng 3 dB. Cách đọc này cũng dùng khi xét độ lợi mã hóa ở Bài 8a.

#pagebreak(weak: true)
== 5.8. Bài tập 5.1–5.4 · Dạng sóng và xác suất <ex5a>

=== Bài 5.1 · Năng lượng của bốn xung hình sin <p5-1>

*Đọc hình.* Mỗi hình chỉ có một chu kỳ và tín hiệu bằng 0 ở ngoài khoảng vẽ. Hai hình đầu từ $0$ đến $2pi$ lần lượt là $sin t$ và $-sin t$. Hình c dịch sang phải $2pi$. Hình d tăng biên độ lên gấp đôi.

#fig([Bốn xung trong đề. Các trục dùng chung thang thời gian và biên độ.])[
  #plot5(184, (s, t, d, c) => {
    for (x, y, a, shift, tx) in (
      (24, 45, 1, 0, [(a) $sin t$]),
      (242, 45, -1, 0, [(b) $-sin t$]),
      (24, 137, 1, 1, [(c) $sin(t-2pi)$]),
      (242, 137, 2, 0, [(d) $2sin t$]),
    ) {
      s(x, y - 36, x, y + 37)
      s(x - 7, y, x + 185, y)
      let b = x + 80 * shift
      c(
        b,
        b + 80,
        z => y - a * 17 * calc.sin(2 * calc.pi * (z - b) / 80),
        steps: 80,
      )
      for (u, v) in ((0, [$0$]), (80, [$2pi$]), (160, [$4pi$])) {
        s(x + u, y - 2, x + u, y + 2)
        t(x + u + (if u == 0 { -8 } else { 4 }), y + 12, v, w: 30)
      }
      for j in (1, 2) {
        s(x - 2, y - j * 17, x + 2, y - j * 17)
        t(x - 10, y - j * 17, [#j], w: 14)
      }
      t(x + 181, y - 9, [$t$], w: 14)
      t(x + 134, y - 32, tx, w: 95)
    }
  })
]

*(a) Xung chuẩn.* Bình phương rồi tích phân trên một chu kỳ. Dùng $sin^2 t=(1-cos 2t)/2$ để tách phần hằng và phần tuần hoàn.
$
  E_a & = integral_0^(2pi) sin^2 t dif t = integral_0^(2pi) (1-cos 2t)/2 dif t \
      & = [t/2 - (sin 2t)/4]_0^(2pi)=pi-0=pi.
$

*(b) Đổi dấu (sign change).* Do $(-sin t)^2 = sin^2 t$, suy ra $E_b=E_a=pi$. Ở bài này, chỉ số dưới ký hiệu các hình a, b, c, d.

*(c) Dịch thời gian (time shift).* Đặt $u=t-2pi$. Khi $t$ tăng từ $2pi$ đến $4pi$, $u$ tăng từ $0$ đến $2pi$. Do đó $E_c=integral_0^(2pi) sin^2 u dif u=pi$.

*(d) Tăng gấp đôi biên độ (doubling).* Bình phương cả hệ số nhân, nên $E_d=integral_0^(2pi)(2sin t)^2 dif t=4E_a=4pi$.

#ans[Đổi dấu hoặc dịch thời gian giữ nguyên năng lượng. Tổng quát, nếu $y(t)=k x(t-t_0)$ thì $E_y=abs(k)^2 E_x$. Với $k$ thực, hệ số năng lượng là $k^2$.]
#key[Chọn *Calculate* và đặt *Angle Unit → Radian*. Ở kiểu nhập MathI, mở mẫu $integral$, nhập $(sin(x))^2$, dùng phím mũi tên điền cận dưới $0$, cận trên $2 times pi$. Bấm *=* để kiểm tra $3.141592654$. Nhân kết quả với 4 được $12.56637061$.]

=== Bài 5.2 · Tín hiệu công suất và trường hợp không thuộc hai loại <p5-2>

*(1) Mũ phức.* Cho $x(t)=A e^(j(2pi f_0 t+theta))$ với $A$ thực, khác 0. Thừa số pha có môđun 1 nên $abs(x(t))^2=A^2$ ở mọi thời điểm. Tích phân trên đoạn dài $T_o$ bằng $A^2 T_o$.
$
  P = lim_(T_o->infinity) (A^2 T_o)/T_o = A^2, quad E = lim_(T_o->infinity) A^2 T_o = infinity.
$
Vì $0<P<infinity$, đây là tín hiệu công suất. Pha ban đầu và tần số không đổi kết quả.

*(2) Bước đơn vị (unit step).* Hàm $u_(-1)(t)$ bằng 0 khi $t<0$ và bằng 1 khi $t>0$. Giá trị tại đúng 0 không làm thay đổi tích phân. Trong cửa sổ đối xứng chỉ nửa dương đóng góp năng lượng.
$
  E(T_o) = integral_0^(T_o/2) 1^2 dif t = T_o/2, quad P = lim_(T_o->infinity) (T_o/2)/T_o = 1/2.
$
Khi $T_o$ tăng vô hạn, $E(T_o)$ cũng tiến đến vô hạn. Đây là tín hiệu công suất. Lấy trung bình chỉ trên đoạn $[0,T_o]$ sẽ đếm thiếu nửa cửa sổ phía âm.

*(3) Tín hiệu giảm chậm.* Đề cho $x(t)=K t^(-1/4)$ khi $t>0$ và bằng 0 khi $t<=0$, với $K!=0$ thực. Bình phương cho $K^2 t^(-1/2)$. Tách cận 0 bằng một số dương $epsilon$ rồi cho $epsilon$ tiến về 0 vì hàm dưới dấu tích phân không bị chặn khi $t$ tiến về 0 từ phải.
$
  E(T_o) &= lim_(epsilon->0^+) integral_epsilon^(T_o/2) K^2 t^(-1/2) dif t \
  &= lim_(epsilon->0^+) 2 K^2 (sqrt(T_o/2)-sqrt(epsilon)) = 2 K^2 sqrt(T_o/2).
$

Năng lượng hữu hạn trên mỗi cửa sổ nhưng tăng theo $sqrt(T_o)$. Chia nó cho độ dài cửa sổ để tính công suất.
$
  E = lim_(T_o -> infinity) 2 K^2 sqrt(T_o/2) = infinity, quad
  P = lim_(T_o -> infinity) (sqrt(2) K^2)/sqrt(T_o)=0.
$

#ans[Hai dạng sóng đầu có công suất lần lượt là $A^2$ và $1/2$. Dạng thứ ba không thuộc hai loại vì $E=infinity$ và $P=0$.]
#key[Để kiểm tra câu 3 khi $K=1$, thử $T_o=200$ rồi $T_o=20000$. Tính $2 times sqrt(T_o/2)$ được 20 rồi 200. Chia từng kết quả cho $T_o$ tương ứng, được 0.1 rồi 0.01. Năng lượng tăng nhưng công suất trung bình trên cửa sổ giảm, phù hợp với giới hạn vừa tính.]

#pagebreak(weak: true)
=== Bài 5.3 · Số lần ngửa sau ba lần tung đồng xu <p5-3>

*(1) Các giá trị có thể.* Gọi H là ngửa, T là sấp, $q=1-p$. Sau ba lần tung độc lập với xác suất ngửa $p$, số lần ngửa $X$ có thể là $0,1,2,3$. Nhân xác suất trong từng chuỗi rồi cộng các chuỗi loại trừ nhau.

#tab(
  [Phân bố của số lần ngửa],
  (.55fr, 1.75fr, 1.15fr, 1.45fr),
  [$x$],
  [Các chuỗi],
  [Khối xác suất],
  [Tích lũy $F_X(x)$],
  [0],
  [TTT],
  [$q^3$],
  [$q^3$],
  [1],
  [HTT, THT, TTH],
  [$3p q^2$],
  [$q^3+3p q^2$],
  [2],
  [HHT, HTH, THH],
  [$3p^2 q$],
  [$1-p^3$],
  [3],
  [HHH],
  [$p^3$],
  [$1$],
)

Tổng các xác suất là $q^3+3p q^2+3p^2 q+p^3=(p+q)^3=1$.

*(2) Lập và vẽ CDF.* Đặt $h_0=q^3$, $h_1=q^3+3p q^2$, $h_2=1-p^3$. CDF đã tính cả khối xác suất tại điểm đầu bên trái của mỗi bậc.
$
  F_X(a)=P(X<=a)=cases(
    0 & quad a<0,
    h_0 & quad 0<=a<1,
    h_1 & quad 1<=a<2,
    h_2 & quad 2<=a<3,
    1 & quad a>=3.
  )
$

#fig([CDF khi $p=1/2$. Chấm đặc thuộc bậc, chấm rỗng không thuộc bậc.])[
  #plot5(149, (s, t, d, c) => {
    let coords = (127, 113.5, 73, 32.5, 19)
    let xs = (39, 108, 196, 284, 372, 425)
    let st = 1.25pt + rgb("#10566b")
    s(39, 127, 427, 127)
    s(108, 132, 108, 8)
    t(83, 10, [$F_X(a)$], w: 45)
    t(426, 140, [$a$], w: 18)
    for j in range(5) {
      let y = coords.at(j)
      let x = xs.at(j)
      let b = xs.at(j + 1)
      if j > 0 {
        s(54, y, x - 3, y, s: (
          paint: luma(60%),
          thickness: .5pt,
          dash: "dotted",
        ))
        s(x, y, x, 127, s: (paint: luma(60%), thickness: .5pt, dash: "dotted"))
        t(x, 140, [#(j - 1)], w: 20)
      }
      t(35, y, ([0], [$h_0$], [$h_1$], [$h_2$], [1]).at(j), w: 32)
      s(x, y, b, y, s: st)
      if j > 0 { d(x, y) }
      if j < 4 { d(b, y, open: true) }
    }
  })
]

Khi $p=1/2$, các bậc trong hình lần lượt có độ cao $1/8$, $1/2$ và $7/8$. Nếu $p=0$ hoặc $p=1$, chỉ còn một bước nhảy duy nhất tại $0$ hoặc $3$.

*(3) Xác suất vượt 1.* Cụm _exceeds 1_ loại trường hợp đúng một lần ngửa. Cộng hai hàng cuối, hoặc lấy phần bù của $F_X(1)$.
$ P(X>1)=P(X=2)+P(X=3)=3p^2(1-p)+p^3=3p^2-2p^3. $
#ans[$P(X>1)=1-F_X(1)=3p^2-2p^3$. Với đồng xu cân đối, xác suất này bằng $1/2$.]
#key[Kiểm tra khi có giá trị $p$ cụ thể. Chọn *Distribution → Binomial CD → Variable*, điền $x=1$, $N=3$, $p=0.5$, xác nhận từng ô bằng *=*. Máy cho $P(X<=1)=0.5$. Lấy 1 trừ kết quả để được xác suất cần tìm.]

=== Bài 5.4 · Ba miền xác suất của cùng một biến Gauss <p5-4>

*Bước 1. Đọc tham số.* Đối chiếu mật độ trong đề với dạng chuẩn ở phần phân phối Gauss.
$
  p_X(x) = 1/(3 sqrt(2pi)) e^(-(x-4)^2/18), quad
  f_X(x) = 1/(sigma sqrt(2pi)) e^(-(x-m)^2/(2 sigma^2)).
$
Từ $x-4$ suy ra $m=4$. Từ $2 sigma^2=18$ suy ra $sigma^2=9$, tức $sigma=3$. Hệ số trước hàm mũ cũng chứa $1/3$, khớp với $1/sigma$.

*Bước 2. Tính từng miền.* Phân phối liên tục nên việc có lấy điểm biên hay không không làm thay đổi xác suất.

*(a) Từ 4 trở lên.* Ngưỡng bằng trung bình, chia đôi diện tích của mật độ.
$ P(X>=4) = Q((4-4)/3) = Q(0)=0.5. $

*(b) Không quá 0.* Lấy diện tích bên trái của điểm cách trung bình $4/3$ độ lệch chuẩn.
$ P(X<=0) = F_X(0)=Q((4-0)/3)=Q(4/3) approx 0.091211. $

*(c) Từ $-2$ trở lên.* Ngưỡng dưới trung bình hai độ lệch chuẩn. Loại bỏ phần đuôi trái đến $-2$.
$ P(X>=-2)=1-Q((4-(-2))/3)=1-Q(2) approx 1-0.022750=0.977250. $

#fig(
  [Phần tô đậm lần lượt ứng với xác suất ở các câu a, b, c. Cả ba đường mật độ đều có tâm tại $x=4$.],
)[
  #plot5(99, (s, t, d, c) => {
    for (i, shift, lb, ub, tx) in (
      (0, 9, 0, 4, [(a) $X>=4$]),
      (1, 155, -4, -4 / 3, [(b) $X<=0$]),
      (2, 301, -2, 4, [(c) $X>=-2$]),
    ) {
      let m = shift + 65
      let h(x) = 79 - 53 * calc.exp(-0.5 * calc.pow((x - m) / 16, 2))
      for j in range(1, 98) {
        let x = m + 16 * (lb + (ub - lb) * j / 98)
        s(x, 79, x, h(x), s: .9pt + rgb("#a8c1d4"))
      }
      c(shift + 1, shift + 129, h)
      s(shift, 79, shift + 130, 79)
      s(m, 79, m, 25, s: (paint: black, dash: "dashed", thickness: .6pt))
      t(m, 90, [$4$], w: 14)
      t(m, 10, tx, w: 100)
      if i > 0 {
        let xx = if i == 1 { m - 16 * 4 / 3 } else { m - 32 }
        s(xx, 79, xx, h(xx))
        t(xx, 90, if i == 1 { [$0$] } else { [$-2$] }, w: 18)
      }
    }
  })
]

#tab(
  [Các cận nhập trực tiếp trong Normal CD cho Bài 5.4],
  (.7fr, 1fr, 1fr, .7fr, .7fr, 1.2fr),
  [Ý],
  [Lower],
  [Upper],
  [$sigma$],
  [$mu$],
  [Xác suất],
  [(a)],
  [$4$],
  [$34$],
  [$3$],
  [$4$],
  [$0.500000$],
  [(b)],
  [$-26$],
  [$0$],
  [$3$],
  [$4$],
  [$0.091211$],
  [(c)],
  [$-2$],
  [$34$],
  [$3$],
  [$4$],
  [$0.977250$],
)

#key[Chọn *MENU → Distribution → Normal CD*. Điền lần lượt *Lower*, *Upper*, $sigma$ và $mu$ theo từng hàng. Dùng phím dấu âm *($-$)* khi nhập số âm. Xác nhận từng giá trị bằng *=*, rồi bấm *=* để tính. Hai cận $4 plus.minus 10 times 3$ thay cho vô cực ở độ chính xác đang dùng. Mục *Normal PD* cho độ cao mật độ tại một điểm, không cho diện tích.]

*Bước 3. Thử nhanh.* Xác suất (b) nhỏ hơn $0.5$ vì miền xét nằm bên trái trung bình. Miền (c) chứa toàn bộ nửa phải và một phần nửa trái nên kết quả phải lớn hơn $0.5$.

#pagebreak(weak: true)
== 5.9. Bài tập 5.5–5.10 · Thiết kế đường truyền PAM <ex5b>

=== Bài 5.5 · Băng gốc 1 MHz, yêu cầu 5 Mbit/s <p5-5>

Kênh có $B=1$ MHz và dùng lọc RC với $r=0.25$. Tìm $M$ nhỏ nhất.

*(a) Maximum symbol rate.* Đảo công thức băng gốc một phía $B=(1+r)R_s/2$.
$ R_(s,max)=(2 B)/(1+r)=(2 times 10^6)/(1+0.25)=1.6 times 10^6 " Bd". $

*(b) Minimum bits per symbol.* Để đạt $R_b=5$ Mbit/s, cần
$ k >= R_b/R_(s,max) = (5 times 10^6)/(1.6 times 10^6) = 3.125. $
Nhóm 3 bit chỉ truyền được $3 times 1.6=4.8$ Mbit/s. Vì độ dài nhóm bit phải nguyên, chọn $k=4$ bit/ký hiệu.

*(c) Số mức.* Với nhóm 4 bit, $M=2^4=16$ mức.

*(d) Actual symbol rate.* Tính lại bằng số bit trên mỗi ký hiệu đã chọn.
$
  R_s = R_b/4 = (5 times 10^6)/4 = 1.25 times 10^6 " Bd", \
  B_"cần" = 1.25 times (1.25 times 10^6)/2 = 781250 " Hz" < 1 " MHz".
$

#ans[$R_(s,max)=1.6$ MBd, $k=4$, $M=16$, $R_s=1.25$ MBd.]
#key[Dùng cùng tiền tố M ở cả hai tốc độ. Nhập $2 times 1 ÷ 1.25$, bấm *=* được $1.6$. Nhập $5 ÷ "Ans"$, bấm *=* được $3.125$. Làm tròn lên thành 4 rồi tính $2^4$ và $5 ÷ 4$.]

=== Bài 5.6 · So sánh 8-PAM và 16-PAM trên tuyến 24 Mbit/s <p5-6>

Băng thông băng gốc cho phép là $5$ MHz, hai đầu dùng lọc RRC với $r=0.25$. Đáp ứng chung là RC. Giữ nguyên tốc độ bit khi thay đổi số mức.

*(a) Minimum modulation order.* Dùng cùng tiền tố M để giản ước $10^6$.
$
  (1+r) R_b/(2k) <= B quad => quad
  k >= ((1+r) R_b)/(2B) = (1.25 times 24)/(2 times 5)=3.
$
Chọn $k=3$, tức $M_min=2^3=8$. 4-PAM cần $1.25 times 24 ÷ 4=7.5$ MHz, vượt mức 5 MHz.

*(b) Tốc độ ký hiệu.* Ba bit tạo một ký hiệu nên $R_s=24/3=8$ MBd.

*(c) Băng thông thực tế.* $B_8=(1+0.25) times 8/2=5$ MHz, vừa đúng giới hạn.

*(d) Tăng gấp đôi số mức.* 16-PAM có $k=4$, nên $R_s=24/4=6$ MBd.
$ B_16 = 1.25 times 6/2 = 3.75 " MHz", quad (B_8-B_16)/B_8=(5-3.75)/5=25%. $

#block(
  breakable: false,
)[Để so sánh khả năng chịu nhiễu (_noise immunity_), giữ cùng biên độ đỉnh và cùng nhiễu tại mẫu thu. Tám mức chia đều đoạn $[-A,+A]$ thành 7 khoảng, còn 16 mức chia thành 15 khoảng. Đặt ngưỡng giữa hai mức kề, biên chịu nhiễu giảm từ $A/7$ xuống $A/15$, còn $7/15 approx 46.7%$ giá trị cũ.]

*(e) Lựa chọn.* 8-PAM vừa đủ băng thông và có khoảng cách giữa các mức lớn hơn 16-PAM. Nếu cần chừa $1.25$ MHz dự phòng, dùng 16-PAM và kiểm tra lại SNR. Đề chưa cho SNR để tính xác suất lỗi.

#ans[Chọn *8-PAM*, $8$ MBd và $5$ MHz. Tăng lên 16-PAM chỉ tiết kiệm $25%$ băng thông vì mỗi ký hiệu tăng từ 3 lên 4 bit.]
#key[Nhập $(1+0.25) times 24 ÷ (2 times 5)$ để được $3$. Tính $2^3=8$. Để thử 16-PAM, thay $k=4$ trong $1.25 times 24 ÷ (2 times k)$.]

=== Bài 5.7 · Phác xung Nyquist tại 40 kBd <p5-7>

*(a) Băng thông Nyquist tối thiểu.* Với $R_s=40 000$ ký hiệu/s và $r=0$, băng thông một phía $B_min=R_s/2=40000/2=20 000$ Hz, tức $20$ kHz.

*(b) Chu kỳ ký hiệu.* Nghịch đảo tốc độ ký hiệu và đổi giây sang microgiây.
$ T=1/R_s=1/(40 times 10^3) " s" = 25 times 10^(-6) " s" = 25 " µs". $

*(c) Điểm triệt để tránh ISI.* Yêu cầu $h(0)=1$ và $h(n T)=0$ với mọi $n$ nguyên khác 0. Trong đoạn đề cho, các thời điểm ấy là $t=plus.minus 25$, $plus.minus 50$ và $plus.minus 75$ µs.

*(d) Vẽ dạng sóng.* Đặt $u=t/T$. Đánh dấu đỉnh giữa, sáu điểm triệt và các giá trị tại $u=0.5$, $1.5$, $2.5$. Hàm chẵn nên có thể lấy đối xứng qua trục tung.
$
  h(0.5T) = 2/pi approx 0.637, quad
  h(1.5T)= -2/(3pi) approx -0.212, quad
  h(2.5T)=2/(5pi) approx 0.127.
$

#fig(
  [Xung sinc chuẩn hóa từ $-3T$ đến $3T$. Mỗi khoảng giữa hai vạch dọc bằng $25$ µs.],
)[
  #plot5(153, (s, t, d, c) => {
    s(15, 104, 425, 104)
    s(220, 8, 220, 132)
    for j in range(-3, 4) {
      let x = 220 + 62 * j
      if j != 0 {
        s(x, 17, x, 131, s: (paint: luma(65%), thickness: .5pt, dash: "dotted"))
      }
      t(x, 141, [#j], w: 27)
    }
    s(213, 17, 228, 17)
    t(204, 16, [$1$], w: 13)
    t(420, 117, [$t ÷ T$], w: 38)
    t(245, 9, [$h(t)$], w: 32)
    c(
      34,
      406,
      x => {
        let z = (x - 220) * calc.pi / 62
        if calc.abs(z) < 1e-8 { 17 } else { 104 - 87 * calc.sin(z) / z }
      },
      steps: 300,
    )
    for j in range(-3, 4) { d(220 + 62 * j, if j == 0 { 17 } else { 104 }) }
  })
]
#key[Nhập $1 ÷ (40 times 10^3) times 10^6$ để được $25$ µs. Ở chế độ Radian, tính $sin(pi times 1.5) ÷ (pi times 1.5)$ để kiểm tra thùy phụ âm. Tại $t=0$ ghi $h(0)=1$, tránh nhập phép chia $0/0$.]

#pagebreak(weak: true)
=== Bài 5.8 · Băng thông cho 16-PAM ở 12 000 bit/s <p5-8>

*Bước chung.* Một xung 16 mức mang $k=log_2 16=4$ bit. Từ $R_b=12 000$ bit/s, suy ra $R_s=R_b/k=12000/4=3000$ Bd.

*(a) Zero ISI và băng thông tối thiểu.* Xung Nyquist lý tưởng cho $B_min=3000/2=1500$ Hz.

*(b) Roll-off 0.2.* Giữ nguyên $R_s$, nhân băng thông tối thiểu với $1+r$.
$ B=(1+0.2) times 3000/2 = 1.2 times 1500=1800 " Hz". $
#ans[Hai băng thông lần lượt là $1.5$ kHz và $1.8$ kHz. Cả hai xung đều có thể thỏa điều kiện không ISI tại thời điểm lấy mẫu.]
#key[Nhập $12000 ÷ 4 ÷ 2$, bấm *=* được $1500$. Bấm tiếp $times 1.2$ rồi *=* để dùng ngay kết quả trước và nhận $1800$.]

=== Bài 5.9 · Từ âm thanh 4 kHz đến xung bốn mức <p5-9>

*(a) Số xung cho một mẫu.* Tốc độ lấy mẫu cao hơn tốc độ Nyquist $25%$. Trước hết nhân đôi băng thông âm thanh, sau đó mới tính phần tăng thêm.
$ f_N=2 times 4000=8000 " Hz", quad f_s=1.25 f_N=10 000 " Hz". $

Lượng tử đều trên miền $[-m_p,+m_p]$ không quá tải. Với $L$ mức, bước lượng tử là $Delta v=(2m_p)/L$, sai số cực đại bằng nửa bước. Đổi $0.1%$ thành $0.001$. Từ yêu cầu sai số, suy ra
$
  abs(e_q)_max = (Delta v)/2 = m_p/L <= 0.001 m_p
  quad => quad L >= 1/0.001=1000.
$

Mỗi xung bốn mức có 4 cách chọn nên $N_4$ xung phân biệt được $4^(N_4)$ từ mã. Thử hai lũy thừa sát 1000 nhất.
$ 4^4=256 < 1000 <= 4^5=1024 quad => quad N_(4,min)=5. $
Năm xung mang $5 times log_2 4=10$ bit. Chọn $L=1024$ cho sai số cực đại bằng $(100%)/1024 approx 0.09766%$ biên độ đỉnh, thỏa đề.

*(b) Băng thông tối thiểu.* Một mẫu sinh 5 ký hiệu, mỗi giây có $10 000$ mẫu.
$ R_s=5 times 10 000=50 000 " Bd", quad B_min=50000/2=25 000 " Hz". $

*(c) Roll-off 25%.* Hệ số này áp dụng cho băng thông truyền sau khi đã biết $R_s$. Nó độc lập với mức lấy mẫu vượt Nyquist ở câu a.
$ B = (1+0.25) times 25 000 = 31 250 " Hz". $

#ans[Mỗi mẫu cần *5 xung 4-PAM*. Băng thông tối thiểu $25$ kHz, với $r=0.25$ cần $31.25$ kHz. Kiểm tra bằng $R_b=10 times 10 000=100 000$ bit/s, chia cho 2 bit/ký hiệu được $50 000$ Bd.]
#key[Nhập $log(1000) ÷ log(4)$ được $4.98289$, làm tròn lên 5. Kiểm tra $4^5=1024$. Bấm $2 times 4000 times 1.25 times 5 ÷ 2$ được $25 000$ Hz. Nhân tiếp với $1.25$ để tính băng thông thực.]

=== Bài 5.10 · Chọn số mức khi chỉ có 30 kHz <p5-10>

*Bước 1. Xác định luồng bit.* Tín hiệu âm thanh có băng thông $10$ kHz, đã được lấy mẫu ở $24$ kHz. Tốc độ này lớn hơn mức Nyquist $2 times 10=20$ kHz. Dùng đúng $24$ kHz để tính tốc độ dữ liệu. Lượng tử $256$ mức cần $n=log_2 256=8$ bit/mẫu.
$ R_b=n f_s=8 times 24 000=192 000 " bit/s". $

*Bước 2. Áp giới hạn băng thông.* Với $B=30$ kHz, $r=0.2$, tốc độ ký hiệu lớn nhất bằng
$ R_(s,max)=(2 times 30 000)/(1+0.2)=50 000 " Bd". $
Mỗi ký hiệu phải mang ít nhất $192000/50000=3.84$ bit. Với cách ghép bit cố định, lấy $k=4$ và $M=2^k=16$.

*Bước 3. Kiểm tra hai giá trị kề nhau.* Nếu chọn 8-PAM, mỗi ký hiệu chỉ mang 3 bit. Nếu chọn 16-PAM, một mẫu 8 bit vừa đủ hai ký hiệu.
$
   B_8 & = 1.2 times (192 000)/(2 times 3) = 38 400 " Hz" > 30 000 " Hz", \
  B_16 & = 1.2 times (192 000)/(2 times 4) = 28 800 " Hz" <= 30 000 " Hz".
$

#ans[Chọn *16-PAM*. Đây là số mức nhỏ nhất dạng $2^k$ thỏa đề, cho $R_s=48$ kBd và $B=28.8$ kHz. Tăng số mức nữa sẽ giảm khoảng cách giữa các mức khi giữ nguyên biên độ đỉnh.]
#key[Tính $log(256) ÷ log(2)$ được 8. Nhập $8 times 24 times 1.2 ÷ (2 times 30)$ được $3.84$. Làm tròn lên 4, tính $2^4$. Thay lại $8 times 24 times 1.2 ÷ (2 times 4)$ được $28.8$ kHz.]

#tab(
  [Đối chiếu kết quả thiết kế PAM. Mọi băng thông trong bảng đều là băng gốc một phía.],
  (.61fr, 1.20fr, .7fr, 1.1fr, .65fr, 1.26fr),
  [Bài],
  [$R_b$],
  [$M$],
  [$R_s$],
  [$r$],
  [$B$ cần dùng],
  [5.5],
  [5 Mbit/s],
  [16],
  [1.25 MBd],
  [0.25],
  [781.25 kHz],
  [5.6],
  [24 Mbit/s],
  [8],
  [8 MBd],
  [0.25],
  [5 MHz],
  [5.6d],
  [24 Mbit/s],
  [16],
  [6 MBd],
  [0.25],
  [3.75 MHz],
  [5.7],
  [Đề cho $R_s$],
  [—],
  [40 kBd],
  [0],
  [20 kHz],
  [5.8a],
  [12 kbit/s],
  [16],
  [3 kBd],
  [0],
  [1.5 kHz],
  [5.8b],
  [12 kbit/s],
  [16],
  [3 kBd],
  [0.2],
  [1.8 kHz],
  [5.9b],
  [100 kbit/s],
  [4],
  [50 kBd],
  [0],
  [25 kHz],
  [5.9c],
  [100 kbit/s],
  [4],
  [50 kBd],
  [0.25],
  [31.25 kHz],
  [5.10],
  [192 kbit/s],
  [16],
  [48 kBd],
  [0.2],
  [28.8 kHz],
)

*Kiểm tra ngược từ đáp án.* Khi các lựa chọn chỉ khác số mức, tính $R_(s,max)=(2B)/(1+r)$ từ băng thông đề cho. Nhân với $log_2 M$ để biết tốc độ bit tối đa ứng với từng phương án. Giữ phương án có số mức nhỏ nhất vẫn đạt tốc độ yêu cầu.

// 6 · Basic Passband Digital Modulations

= 6 · Điều chế số thông dải <l6>

== 6.1. Từ tốc độ bit đến hai mép phổ <t6-1>

Một ký hiệu (*symbol*) chọn một trong $M=2^n$ trạng thái. Đọc “bit rate” là số bit trong một giây, “baud rate” là số lần chọn ký hiệu trong một giây. Một ký hiệu có thời lượng $T$ và kéo dài qua $n$ khoảng bit $T_b$ nếu mỗi ký hiệu mang đúng $n$ bit. #src[6 · tr. 3–10, 22–25]

$ n=log_2 M, quad R_s=R_"baud"=R_b/n, quad T=1/R_s=n T_b. $

Xung Nyquist lý tưởng có $h(t)=op("sinc")(t/T)$, phổ chữ nhật đến $W_0=1/(2T)$. Xung raised cosine (RC) vẫn triệt tại $t=k T$ với $k$ nguyên khác 0. Phần dư $W-W_0$ được tính so với $W_0$, vì vậy $r=(W-W_0)/W_0$ với $0<=r<=1$. Biểu thức đầy đủ của phổ và xung RC nằm ở phần ISI của Bài 5.

$ W=(1+r)R_s/2, quad f_"low"=f_c-W, quad f_"high"=f_c+W. $
$ B_"DSB"=f_"high"-f_"low"=2W=(1+r)R_s. $

Phổ băng gốc một phía dừng ở $W$. Khi nhân với sóng mang, hai phía quanh *một* tần số trung tâm dương $f_c$ chiếm $2W$. Không cộng thêm bản sao ở $-f_c$. Quy tắc này áp dụng cho ASK, PSK và QAM với cùng cách tạo dạng xung. Với FSK còn phải tính khoảng cách giữa hai tần số ngoài cùng.

#tab(
  [Nhận dạng từ dạng sóng và chòm sao],
  (1.15fr, 2.1fr, 2.25fr),
  [Họ điều chế],
  [Đại lượng thay đổi],
  [Dấu hiệu trên hình],
  [ASK, OOK],
  [Biên độ của cùng một sóng mang],
  [OOK có một trạng thái ở gốc tọa độ.],
  [FSK],
  [Tần số ứng với từng ký hiệu],
  [Số chu kỳ trong một khoảng $T$ thay đổi.],
  [PSK],
  [Pha, với cùng biên độ danh định],
  [Các điểm cùng bán kính. BPSK có hai điểm đối nhau.],
  [QAM],
  [Hai biên độ trên hai nhánh vuông pha],
  [Có thể thay đổi cả bán kính và góc. Đếm tổng số điểm.],
)

== 6.2. ASK, OOK và các mức biên độ <t6-2>

*Amplitude shift keying* dùng $M$ biên độ để biểu diễn dữ liệu. Với $E_i$ là năng lượng của dạng sóng thứ $i$, trong một chu kỳ ký hiệu, cách viết theo hàm cơ sở của slide 4 là

$ psi_1(t)=sqrt(2/T)cos(omega_c t+phi), quad a_i=sqrt(E_i), $
$ s_i(t)=a_i psi_1(t)=sqrt((2 E_i)/T)cos(omega_c t+phi). $

Mạch phát dùng bộ dao động tại $f_c$ và bộ nhân. Với OOK (*on–off keying*), bit 0 tắt sóng mang, bit 1 cho sóng mang đi qua. Vì $n=1$, $B=(1+r)R_b$. Với 4-ASK, bốn mức có thể gán lần lượt cho 00, 01, 10, 11 nên tốc độ ký hiệu giảm còn một nửa nếu giữ $R_b$.

OOK có mạch đơn giản, tiết kiệm năng lượng ở các khoảng tắt, thích hợp cho cảm biến. Sự thay đổi độ lợi làm dịch các mức thu so với ngưỡng, vì thế ASK nhạy với biến động biên độ. Bài giảng nêu ví dụ Morse, máy phát laser và truyền dữ liệu trên sợi quang. Ở ví dụ đường thoại, slide nêu mức đến 1 200 bit/s cho ASK hoặc FSK. Đây là giá trị ứng dụng trong ví dụ. #src[6 · tr. 9–13]

#fig(
  [Khối phát và thu quang. Bên trái là mô-đun SFP+, bên phải là cấu tạo bên trong một mô-đun QSFP. Ảnh của D. Nosachev và Dragon Sully.],
)[
  #grid(
    columns: (1fr, 1fr),
    gutter: 5pt,
    align: horizon,
    image("assets/09.jpg", width: 100%, alt: "Mô-đun thu phát SFP+"),
    image(
      "assets/11.jpg",
      width: 100%,
      alt: "Mạch và đầu nối quang trong mô-đun QSFP",
    ),
  )
]

Trên tuyến quang, khối phát biến tín hiệu điện thành biến thiên ánh sáng, đầu thu tách quang rồi khôi phục tín hiệu điện. Trong mô hình OOK, đại lượng cần phân biệt là hai mức ánh sáng. Hình thiết bị cho biết nơi diễn ra chuyển đổi điện–quang. Muốn xác định cách gán bit vẫn phải đọc sơ đồ điều chế trong đề.

== 6.3. FSK, khoảng cách tần số và hai kiểu thu <t6-3>

*Binary frequency shift keying* dùng $A cos(2 pi f_1 t)$ cho bit 1 (*mark*) và $A cos(2 pi f_0 t)$ cho bit 0 (*space*). Tâm hai tần số là $f_c=(f_1+f_0)/2$. Độ lệch tần (*frequency deviation*) là $Delta f=abs(f_1-f_0)/2$. Nếu đề đã cho *separation*, dùng nguyên hiệu đó khi cộng vào băng thông. #src[6 · tr. 14–18]

$ B_"BFSK"=(1+r)R_s+2Delta f. $

Với MFSK, có $M$ tần số. Slide 17 đặt $f_d$ bằng nửa khoảng cách hai tần số kề. Đặt $i$ chạy từ 1 đến $M$ để tránh lệch một vị trí.

$ s_i(t)=A cos(2pi f_i t), quad f_i=f_c+(2i-1-M)f_d. $
$ f_M-f_1=2(M-1)f_d, quad B_"MFSK"=2W+f_M-f_1. $

Mỗi ký hiệu mang thêm bit khi tăng $M$, nhưng dải trải giữa các tần số cũng thay đổi. Phải tính cả hai số hạng mới kết luận được độ rộng phổ. FSK ít nhạy với biến thiên biên độ hơn ASK. Slide nêu các ứng dụng trên vô tuyến HF 3–30 MHz và mạng cục bộ dùng cáp đồng trục.

#fig(
  [Hai bộ thu FSK. Mỗi hàng mô tả đường đi từ tín hiệu thu đến quyết định bit.],
)[
  #set text(size: 10.9pt)
  #let box6(x) = block(
    width: 100%,
    inset: 5pt,
    stroke: 0.5pt + blue,
    fill: tint,
  )[#align(center)[#x]]
  #grid(
    columns: (76pt, 1fr, 13pt, 1fr, 13pt, 1fr),
    align: center + horizon,
    row-gutter: 6pt,
    [*Không đồng bộ pha*],
    box6([Hai lọc thông dải tại $f_0$, $f_1$]),
    [→],
    box6([Tách bao từng nhánh]),
    [→],
    box6([Lấy mẫu và so sánh]),

    [*Đồng bộ pha*],
    box6([Nhân với hai sóng nội đồng bộ]),
    [→],
    box6([Hai lọc thông thấp]),
    [→],
    box6([Lấy mẫu và so sánh]),
  )
]

Ở bộ thu không kết hợp (*non-coherent*), so sánh hai đường bao ở cuối bit. Ở bộ thu kết hợp (*coherent*), nhánh cùng tần số đưa thành phần mong muốn về băng gốc. Lọc thông thấp giữ thành phần này trước khi so sánh. Cần phân biệt bề rộng toàn dải của BPF với tần số cắt một phía của LPF.

== 6.4. BPSK, DBPSK, QPSK và MPSK <t6-4>

Theo slide 19, bit 1 dùng $A cos(2pi f_c t)$ và bit 0 dùng $A cos(2pi f_c t+pi)$. Hai tín hiệu BPSK đối cực (*antipodal*). Với DBPSK, so pha ký hiệu hiện tại với pha trước nó. Bit 0 giữ pha, bit 1 đảo $180 degree$. Ví dụ, từ pha tham chiếu $0 degree$, chuỗi 0101 tạo dãy pha $0 degree,180 degree,180 degree,0 degree$. Muốn tìm bit đầu, phải biết pha tham chiếu.

QPSK dùng $s(t)=A cos(2pi f_c t+phi)$ và bốn pha. Trên mặt phẳng chòm sao, trục ngang là $I$ (*in-phase*), trục đứng là $Q$ (*quadrature*). Độ dài vectơ cho biên độ, góc cho pha. Đọc nhãn tại điểm gần mẫu thu nhất. Với bốn điểm đối xứng qua hai trục, có thể xét dấu từng tọa độ.

#let plane6(kind) = box(width: 141pt, height: 142pt)[
  #set text(size: 10pt)
  #place(top + left, dx: 8pt, dy: 65pt, line(
    length: 124pt,
    stroke: 0.6pt + ink,
  ))
  #place(top + left, dx: 70pt, dy: 6pt, line(
    end: (0pt, 118pt),
    stroke: 0.6pt + ink,
  ))
  #place(top + left, dx: 131pt, dy: 50pt)[$I$]
  #place(top + left, dx: 85pt, dy: 2pt)[$Q$]
  #if kind < 2 {
    let m = if kind == 0 { 4 } else { 8 }
    place(top + left, dx: 33pt, dy: 28pt, circle(radius: 37pt, stroke: (
      paint: linecolor,
      thickness: 0.6pt,
      dash: "dashed",
    )))
    for i in range(m) {
      let angle = if m == 4 { 45deg + 90deg * i } else { 45deg * i }
      let names = if m == 4 { ("11", "01", "00", "10") } else {
        ("000", "001", "010", "011", "100", "101", "110", "111")
      }
      let x = calc.cos(angle)
      let y = calc.sin(angle)
      place(top + left, dx: 67.5pt + x * 37pt, dy: 62.5pt - y * 37pt, circle(
        radius: 2.5pt,
        fill: blue,
      ))
      place(top + left, dx: 60pt + x * 51pt, dy: 60pt - y * 51pt, box(
        width: 20pt,
        fill: white,
      )[#align(center)[#(names.at(i))]])
    }
  } else {
    for a in (-3, -1, 1, 3) {
      for b in (-3, -1, 1, 3) {
        place(top + left, dx: 67.5pt + 13pt * a, dy: 62.5pt + 13pt * b, circle(
          radius: 2.5pt,
          fill: blue,
        ))
      }
    }
  }
  #place(top + left, dy: 129pt, box(width: 140pt)[#align(
    center,
  )[*#(("QPSK", "8-PSK", "16-QAM").at(kind))*]])
]
#fig(
  [Đếm trạng thái trên mặt phẳng I–Q. Hai hình PSK theo slide 24. Lưới 16-QAM minh họa 16 tổ hợp trên hai nhánh.],
)[
  #grid(
    columns: (1fr, 1fr, 1fr),
    align: center,
    plane6(0), plane6(1), plane6(2),
  )
]
#tab(
  [Nhãn QPSK phụ thuộc hình của câu hỏi],
  (1fr, 1fr, 1fr, 1fr),
  [Góc pha],
  [Dấu $(I,Q)$],
  [Tr. 20, 24 và đề 8],
  [Ví dụ tr. 21],
  [$45 degree$],
  [$(+,+)$],
  [11],
  [11],
  [$135 degree$],
  [$(-,+)$],
  [01],
  [10],
  [$225 degree$],
  [$(-,-)$],
  [00],
  [01],
  [$315 degree$],
  [$(+,-)$],
  [10],
  [00],
)

*MPSK.* Tám pha mang 3 bit mỗi ký hiệu. Ở cùng bán kính, góc giữa hai điểm càng nhỏ thì càng khó phân biệt hai pha khi có nhiễu.

Khi khôi phục đồng hồ, lưu ý chuỗi giữ nguyên pha không có chuyển tiếp mới. Với OQPSK (*offset QPSK*), hai nhánh I và Q chuyển mức lệch thời điểm. Đề cương trang 2 có nêu OQPSK, bài giảng không cho công thức băng thông riêng. #src[6 · tr. 19–25]

== 6.5. QAM và ba ví dụ dùng chung một dải tần <t6-5>

Hai tín hiệu $d_1(t)$, $d_2(t)$ điều khiển hai sóng mang cùng tần số lệch pha $90 degree$. Ở máy thu, nhân lần lượt với $2cos(2pi f_c t)$ và $2sin(2pi f_c t)$ rồi lọc thông thấp để lấy lại hai nhánh. Dấu cộng dưới đây theo quy ước của slide 28.

$ s(t)=d_1(t)cos(2pi f_c t)+d_2(t)sin(2pi f_c t). $

Slide 26 minh họa 8 góc, mỗi góc có 2 biên độ. Slide 27 minh họa 12 góc, trong đó chỉ 4 góc có thêm một mức. Cả hai đều cho 16 điểm nên $n=4$. Cách bố trí có thể khác lưới vuông. Đừng nhân mọi góc với mọi bán kính khi hình chỉ vẽ một số tổ hợp. Các bậc QAM nêu trong bài gồm 4, 16, 32, 64, 128 và 256, với ứng dụng ở truyền hình cáp. #src[6 · tr. 26–28]

*Ví dụ liên hoàn.* Dải cho phép từ 200 đến 300 kHz có độ rộng $B=300-200=100$ kHz. Chọn tâm $f_c=(200+300)/2=250$ kHz. Với $r=1$, mỗi phổ quanh một sóng mang có bề rộng $2R_s$. #src[6 · tr. 13, 16, 23]

#tab(
  [Cùng dải 100 kHz, ba cách phân bổ băng thông],
  (1.15fr, 2.3fr, 1.35fr),
  [Điều chế],
  [Suy ra $R_s$ theo kBd],
  [Tốc độ bit],
  [ASK nhị phân],
  [$100/2=50$],
  [$50$ kbit/s],
  [BFSK],
  [Chọn $2Delta f=50$ kHz. Khi đó $(100-50)/2=25$.],
  [$25$ kbit/s],
  [QPSK],
  [$100/2=50$],
  [$2 dot 50=100$ kbit/s],
)

Ở ví dụ FSK, hai tần số là $250-25=225$ và $250+25=275$ kHz. Mỗi dải rộng 50 kHz, gặp nhau tại 250 kHz. Đây là cách chia được chọn cụ thể trong bài giảng.

== 6.6. Từ ngưỡng quyết định đến BER <t6-6>

Giả sử truyền nhị phân, thỏa tiêu chuẩn Nyquist thứ nhất và nhiễu độc lập với dữ liệu. Tại thời điểm $i T$, mẫu thu bằng mức $d_i$ cộng nhiễu Gauss trung bình 0, phương sai $sigma_N^2$. Ký hiệu $p_0(x)$ và $p_1(x)$ là hai mật độ có điều kiện, tâm lần lượt ở $d_0<d_1$. So sánh mẫu thu với ngưỡng $S$. #src[6 · tr. 29–35]

$
  Q_0=integral_S^infinity p_0(x) dif x, quad Q_1=integral_(-infinity)^S p_1(x) dif x, quad P_b=P_0 Q_0+P_1 Q_1.
$

$Q_0$ là xác suất nhận 1 khi phát 0, còn $Q_1$ đảo hai vai trò. Với $P_0=P_1=1/2$ và hai phương sai bằng nhau, hai đuôi lỗi cân nhau khi $S=(d_0+d_1)/2$. Khoảng cách từ mỗi tâm đến ngưỡng bằng nửa khoảng cách giữa hai mức.

$ P_b=Q((d_1-d_0)/(2sigma_N))=1/2 op("erfc")((d_1-d_0)/(2sqrt(2)sigma_N)). $

#tab(
  [Bộ thu phối hợp, hai bit đồng xác suất. Đặt $gamma=E_s/N_0$ ở dạng tuyến tính],
  (1fr, 1.05fr, 1.3fr, 1.9fr),
  [Tín hiệu],
  [$d_0,d_1$],
  [Ngưỡng và $P_b$],
  [Theo năng lượng ký hiệu trung bình],
  [BPSK],
  [$-d,+d$],
  [$S=0$, $Q(d/sigma_N)$],
  [$Q(sqrt(2gamma))=1/2 op("erfc")(sqrt(gamma))$],
  [OOK],
  [$0,d$],
  [$S=d/2$, $Q(d/(2sigma_N))$],
  [$Q(sqrt(gamma))=1/2 op("erfc")(sqrt(gamma/2))$],
)

Ở slide 34, tỉ số SNR sau lọc phối hợp là $E_s/(N_0/2)=2gamma$. Trước khi thay số, hãy xem tung độ là BER và hoành độ là $E_s/N_0$ hay SNR. Với BPSK, công suất mức trung bình tỉ lệ $d^2$, còn OOK là $d^2/2$. Cùng $gamma$, đối số $Q$ của BPSK lớn hơn nên BER nhỏ hơn. Để cùng BER, OOK cần $gamma$ gấp đôi, tương đương $10log_10 2 approx 3.01$ dB.

#key[Với $E_s/N_0=0$ dB, đổi thành $10^(0/10)=1$. Dùng Distribution → Normal CD, Upper $=10$, $sigma=1$, $mu=0$. Nhập Lower bằng $sqrt(2)$ cho BPSK hoặc 1 cho OOK. Kết quả lần lượt xấp xỉ 0,07865 và 0,15866. Đây là cách đọc hai đường cong ở tr. 35.]

== 6.7. Bài tập điều chế thông dải <ex6>

=== Bài 6.1 · Vẽ OOK từ chuỗi 10110000 <p6-1>

*(a) Chia trục thời gian.* Dữ liệu có $R_b=200$ kbit/s. Mỗi bit dài $T_b=1/(200 times 10^3)=5$ µs. Sóng mang $f_c=800$ kHz có chu kỳ $T_c=1.25$ µs. Mỗi ô chứa $f_c T_b=4$ chu kỳ nếu bit bằng 1. Tám ô kéo dài 40 µs. Giữ sóng trong các ô 1, 3, 4 và đặt mức 0 ở các ô còn lại.

#fig(
  [Dạng sóng OOK trước lọc. Trục ngang tính bằng µs. Hai bit 1 liên tiếp tạo tám chu kỳ liên tục.],
)[
  #box(width: 450pt, height: 99pt)[
    #set text(10.5pt)
    #let data = (1, 0, 1, 1, 0, 0, 0, 0)
    #for i in range(9) {
      place(top + left, dx: 16pt + 52pt * i, dy: 15pt, line(
        end: (0pt, 56pt),
        stroke: (thickness: 0.48pt, paint: linecolor, dash: "dashed"),
      ))
      place(top + left, dx: 6pt + 52pt * i, dy: 75pt, box(width: 20pt)[#align(
        center,
      )[#(5 * i)]])
      if i < 8 {
        place(top + left, dx: 36pt + 52pt * i, dy: 1pt, strong(str(data.at(i))))
        let y(k) = 43pt - 23pt * data.at(i) * calc.cos(k * 15deg)
        let xy(k) = (16pt + i * 52pt + 52pt * k / 96, y(k))
        place(top + left, curve(
          curve.move(xy(0)),
          ..range(1, 97).map(k => curve.line(xy(k))),
          stroke: 1.05pt + blue,
        ))
        if data.at(i) == 1 and (i == 0 or data.at(i - 1) == 0) {
          place(top + left, dx: 16pt + 52pt * i, dy: 20pt, line(
            end: (0pt, 23pt),
            stroke: 1pt + blue,
          ))
        }
        if data.at(i) == 1 and data.at(i + 1) == 0 {
          place(top + left, dx: 16pt + 52pt * (i + 1), dy: 20pt, line(
            end: (0pt, 23pt),
            stroke: 1pt + blue,
          ))
        }
      }
    }
    #place(top + left, dx: 12pt, dy: 43pt, line(
      length: 427pt,
      stroke: 0.3pt + ink,
    ))
    #place(top + left, dx: 440pt, dy: 46pt)[$t$]
  ]
]

*(b) Tính băng thông khi tạo dạng xung.* OOK có hai trạng thái, mỗi ký hiệu một bit. Suy ra $R_s=200$ kBd. Với $r=0.2$, mỗi bên chiếm $W=1.2 times 200/2=120$ kHz. Hai mép phổ nằm ở 680 và 920 kHz.

#ans[$B=920-680=240$ kHz. Số 800 kHz chỉ vị trí tâm phổ.]
#key[Giữ đơn vị kHz và kbit/s. Bấm $800 div 200$ để đếm chu kỳ, rồi $(1+0.2) times 200$ để tính băng thông theo kHz.]

=== Bài 6.2 · Mark, space và bộ lọc ở tốc độ cao nhất <p6-2>

*(a) Tách độ lệch khỏi khoảng cách.* Đề cho $f_1=1500$ Hz, $f_0=1200$ Hz. Trung điểm là $f_c=(1500+1200)/2=1350$ Hz. Hiệu hai tần số là 300 Hz, nên $Delta f=300/2=150$ Hz.

#pagebreak(weak: true)
*(b) Thu không kết hợp.* Hai bộ lọc thông dải phải đặt tại *1 200 Hz và 1 500 Hz*. Để hiểu “highest bit rate” theo hình hai dải kề nhau ở trang 15 và ví dụ trang 16, cho hai dải bằng nhau, rộng nhất mà vừa tiếp xúc. Nếu mỗi dải có nửa bề rộng $W$, điều kiện mép trong gặp nhau là

$ 1200+W=1500-W quad => quad 2W=300 " Hz". $

Mỗi BPF rộng 300 Hz. Nhánh space đi từ 1 050 đến 1 350 Hz, nhánh mark đi từ 1 350 đến 1 650 Hz. Cả hai nhánh trải rộng 600 Hz.

*(c) Thu kết hợp.* Sau nhân đồng bộ, tâm mỗi dải mong muốn được chuyển về 0. Bộ lọc thông thấp trong mỗi nhánh chỉ cần giữ phần từ 0 đến $W=150$ Hz ở phía tần số dương.

#ans[$Delta f=150$ Hz. Với hai phổ vừa chạm, mỗi BPF rộng 300 Hz và tần số cắt LPF là 150 Hz.]

*Điều kiện của kết quả.* Theo quan hệ tạo xung của slide, $(1+r)R_b=300$ Hz ở giới hạn trên vừa dùng. Tốc độ là 300 bit/s nếu $r=0$ và 150 bit/s nếu $r=1$. Đề không chỉ rõ $r$ hay quy tắc khác về mức chồng phổ. Chỉ từ hai tần số không thể suy ra một tốc độ duy nhất cho mọi bộ thu.
#key[Nhập $(1500-1200) div 2$ để nhận 150. Tính $1200+150$ và $1500-150$ để kiểm tra hai mép cùng bằng 1 350.]

=== Bài 6.3 · Giữ 2 Mbit/s khi đổi bậc điều chế <p6-3>

*(a) và (b).* Với BPSK, $M=2$ nên $n=1$. Tốc độ baud $R_s=2/1=2$ MBd. Nhân một lần với $1+r=1.2$ để được $B=2.4$ MHz.

*(c).* Với từng họ còn lại, tính $n=log_2 M$, chia 2 Mbit/s cho $n$, sau đó nhân kết quả với 1,2. Giữ nguyên phân số ở dòng 8-PSK cho đến bước cuối.

#tab(
  [So sánh ở cùng tốc độ bit và roll-off 0,2],
  (1.2fr, 1fr, 1.4fr, 1.55fr),
  [Điều chế],
  [$n$ (bit)],
  [$R_s$ (MBd)],
  [$B$ (MHz)],
  [BPSK],
  [$1$],
  [$2/1=2$],
  [$1.2 times 2=2.4$],
  [QPSK],
  [$2$],
  [$2/2=1$],
  [$1.2 times 1=1.2$],
  [8-PSK],
  [$3$],
  [$2/3 approx 0.6667$],
  [$1.2 times 2/3=0.8$],
  [16-QAM],
  [$4$],
  [$2/4=0.5$],
  [$1.2 times 0.5=0.6$],
  [16-PSK],
  [$4$],
  [$2/4=0.5$],
  [$1.2 times 0.5=0.6$],
)

Cụm “8-QPSK” ở cuối câu không xác định một chòm sao duy nhất vì QPSK có bốn pha. Nếu ý đề là *tám trạng thái*, 8-PSK và 8-QAM đều có 3 bit/ký hiệu với băng thông 0,8 MHz. Nếu hình chỉ có bốn điểm, dùng dòng QPSK. Cùng tốc độ baud và băng thông chưa bảo đảm cùng BER.

#key[Thử 8-PSK bằng $2 div 3$ rồi nhân trực tiếp Ans với 1,2. Không gõ lại số 0,6667 đã làm tròn.]

=== Bài 6.4 · Tiếng nói qua PCM và QPSK <p6-4>

*(a) Tốc độ baud.* Tần số âm cao nhất 3,4 kHz cho $f_s=2 times 3.4=6.8$ nghìn mẫu/s tại Nyquist. Mỗi mẫu có 8 bit. Do đó $R_b=8 times 6.8=54.4$ kbit/s. Mỗi ký hiệu QPSK mang 2 bit nên $R_s=54.4/2=27.2$ kBd.

*(b) Băng thông.* Với $r=1$, $B=(1+1) times 27.2=54.4$ kHz. Hai số 54,4 giống nhau do số bit/ký hiệu và hệ số mở rộng phổ đều bằng 2.

*(c) Lấy mẫu thoại thực tế.* Theo khung PCM thoại của Bài 4, thay tốc độ lấy mẫu bằng 8 000 mẫu/s. Tính lại các khối, không nhân Nyquist lần nữa.

$ R_b=8 times 8000=64000 " bit/s", quad R_s=64000/2=32000 " Bd". $
$ B=(1+1) times 32000=64000 " Hz". $
#ans[Ở Nyquist được 27,2 kBd và 54,4 kHz. Với thoại lấy mẫu 8 kHz được 32 kBd và 64 kHz.]
#key[Nhập $2 times 3.4 times 8 div 2$, bấm =, rồi $times 2$ và =. Thay cả cụm $2 times 3.4$ bằng 8 khi tính câu (c).]

=== Bài 6.5 · 8-QAM trong băng thông 2 MHz <p6-5>

Mỗi ký hiệu mang $log_2 8=3$ bit. Từ $B=(1+r)R_s$, tốc độ lớn nhất ứng với $r=0$ nếu đề cho phép xung Nyquist lý tưởng. Khi đó $R_s=2$ MBd.

$ R_b=R_s log_2 M=(2 times 10^6)/(1+0) times 3=6 times 10^6 " bit/s". $

#ans[*6 Mbit/s* là giới hạn lý tưởng. Với hệ số dư cho trước, tốc độ là $6/(1+r)$ Mbit/s.]
#key[Nhập $2 times (ln 8 div ln 2)$ và bấm =. Vì băng thông cho theo MHz nên kết quả ở Mbit/s.]

=== Bài 6.6 · PSK và FSK nhị phân với r bằng 1 <p6-6>

Nguồn 1 Mbit/s đưa qua bộ tạo xung Nyquist rồi mới đưa lên sóng mang. Nhị phân nên $R_s=1$ MBd. Từ $r=1$ suy ra $W=(1+1) times 1/2=1$ MHz.

*(a) PSK.* Hai biên quanh cùng tâm có bề rộng $2W=2$ MHz.

*(b) FSK.* Hai tần số cách nhau 100 kHz, tức $2Delta f=0.1$ MHz. Lấy mép cao của sóng mang trên trừ mép thấp của sóng mang dưới.

$ B=(f_(c 1)+W)-(f_(c 0)-W)=0.1+2 times 1=2.1 " MHz". $
#ans[PSK chiếm 2 MHz, FSK chiếm 2,1 MHz. Khoảng 100 kHz là hiệu hai tần số.]
#key[Tính $(1+1) times 1$, sau đó cộng $100 div 1000$ để đổi kHz sang MHz.]

#pagebreak(weak: true)
=== Bài 6.7 · Giảm roll-off xuống 0,2 <p6-7>

Đề yêu cầu làm lại Bài 6.6, nên giữ cả tốc độ 1 MBd và khoảng cách 0,1 MHz. Nửa bề rộng mỗi phổ giảm còn $W=1.2 times 1/2=0.6$ MHz.

*(a)* Với PSK, $B=2W=1.2$ MHz. *(b)* Với FSK, $B=2W+0.1=1.3$ MHz. Kiểm tra độc lập bằng hiệu hai kết quả mới. Hiệu phải là 0,1 MHz do chưa thay đổi hai tần số sóng mang.

#ans[PSK 1,2 MHz và FSK 1,3 MHz. Cả hai giảm 0,8 MHz so với Bài 6.6.]
#key[Nhập $1.2 times 1$ rồi *=*. Cộng tiếp $100 div 1000$ rồi *=*. Xem thêm ở tr. #pg(<calc2>).]

=== Bài 6.8 · Bốn mức vào và bốn tần số <p6-8>

Cụm “Repeat Prob 6” đưa $r$ trở về 1. Có $M=4$ nên $n=2$ và $R_s=1/2=0.5$ MBd. Một phổ quanh một tần số có $W=2 times 0.5/2=0.5$ MHz.

*(a)* Khi bốn mức vào điều khiển bốn pha, $B_"PSK"=2W=1$ MHz.

*(b)* Có ba khoảng cách kề, mỗi khoảng 100 kHz. Dùng công thức trang 17, $2f_d=100$ kHz nên bốn độ lệch so với tâm là $-150,-50,+50,+150$ kHz. Trừ hai tần số ngoài cùng được 300 kHz.

$ B_"4FSK"=(f_4+W)-(f_1-W)=0.3+2 times 0.5=1.3 " MHz". $

#ans[PSK 1 MHz, 4-FSK 1,3 MHz. FSK trùng kết quả Bài 6.7 do phần trải tần tăng đúng bằng phần phổ xung giảm.]
#key[Nhập $(1+1) times 1 div 2$, bấm =, sau đó cộng $(4-1) times 100 div 1000$.]

=== Bài 6.9 · Chọn điều chế cho tuyến 5 MHz <p6-9>

Tuyến vô tuyến cần 12 Mbit/s. Hai bộ lọc RRC ở hai đầu cùng $r=0.25$ tạo đáp ứng RC tổng. Hệ số 1,25 xuất hiện một lần.

*(a) và (b).* Dùng $R_s=R_b/log_2 M$ và $B=(1+r)R_s$. Tính hiệu suất phổ (*spectral efficiency*) bằng cách chia tốc độ bit cho bề rộng phổ thực sự chiếm dụng.

#tab(
  [Tuyến 12 Mbit/s với băng thông khả dụng 5 MHz],
  (1.45fr, 1fr, 1fr),
  [Đại lượng],
  [QPSK],
  [16-QAM],
  [Bit/ký hiệu],
  [$log_2 4=2$],
  [$log_2 16=4$],
  [$R_s$ (MBd)],
  [$12/2=6$],
  [$12/4=3$],
  [$B$ (MHz)],
  [$1.25 times 6=7.5$],
  [$1.25 times 3=3.75$],
  [$R_b/B$ (bit/s/Hz)],
  [$12/7.5=1.6$],
  [$12/3.75=3.2$],
  [Dư băng thông (MHz)],
  [$5-7.5=-2.5$],
  [$5-3.75=1.25$],
)

*(c)* Chỉ 16-QAM thỏa điều kiện vì $3.75<=5<7.5$. Tuyến đòi tối thiểu $12/5=2.4$ bit/s/Hz nếu xét trên cả dải cấp phát.

*(d)* Với cùng năng lượng ký hiệu trung bình, các điểm 16-QAM gần nhau hơn. Nhiễu dễ đẩy điểm thu qua biên quyết định hơn, nên để giữ cùng BER trong điều kiện thu và mã hóa tương đương, 16-QAM cần SNR cao hơn. Đề không cho BER mục tiêu hay công suất nhiễu để tính một con số dB cụ thể.

#ans[*16-QAM* dùng 3,75 MHz, còn dư 1,25 MHz và đạt 3,2 bit/s/Hz trên phổ chiếm dụng.]
#key[Nhập $1.25 times 12 div 4$ rồi =. Bấm $12 div "Ans"$ để được 3,2. Đổi mẫu 4 thành 2 để kiểm tra QPSK.]

=== Bài 6.10 · Phổ PAM sau khi dịch lên sóng mang <p6-10>

*(a)* Với $R_s=200$ kBd và $r=0.5$, bề rộng băng gốc một phía là $W=(1+0.5) times 200/2=150$ kHz.

*(b)* Phổ DSB có hai phần đối xứng quanh $f_c$, nên $B=2W=300$ kHz.

*(c)* Đặt $W_0=R_s/2=100$ kHz. Miền phẳng kết thúc ở độ lệch $2W_0-W=50$ kHz, còn miền chuyển tiếp kết thúc ở độ lệch 150 kHz.

#fig(
  [Một bản sao phổ RC quanh tần số mang dương. Các số dưới trục là độ lệch so với sóng mang, tính bằng kHz.],
)[
  #box(width: 440pt, height: 121pt)[
    #set text(10.5pt)
    #place(top + left, dx: 10pt, dy: 83pt, line(
      length: 416pt,
      stroke: 0.6pt + ink,
    ))
    #for j in (-3, -1, 0, 1, 3) {
      let x = 220pt + j * 60pt
      place(top + left, dx: x, dy: 15pt, line(end: (0pt, 73pt), stroke: (
        thickness: 0.45pt,
        paint: linecolor,
        dash: "dashed",
      )))
      place(top + left, dx: x - 22pt, dy: 92pt, box(width: 44pt)[#align(
        center,
      )[#if j == 0 { [$f_c$] } else {
        [#(if j > 0 { "+" } else { "−" })#(50 * calc.abs(j))]
      }]])
    }
    #let point(j) = {
      let z = calc.abs(j - 150)
      let a = if z <= 50 { 1 } else { calc.pow(calc.cos((z - 50) * 0.9deg), 2) }
      (40pt + j * 1.2pt, 83pt - 61pt * a)
    }
    #place(top + left, curve(
      curve.move(point(0)),
      ..range(1, 301).map(j => curve.line(point(j))),
      stroke: 1.35pt + blue,
    ))
    #place(top + left, dx: 201pt, dy: 4pt)[300 kHz]
    #place(top + left, dx: 427pt, dy: 79pt)[$f$]
  ]
]

*(d)* Tạo dạng xung giới hạn phần phổ dư và vẫn bảo đảm các xung lân cận bằng 0 đúng lúc lấy mẫu khi thỏa tiêu chuẩn Nyquist. Chọn $r$ lớn làm vùng chuyển tiếp rộng hơn và chiếm thêm phổ. Nếu máy thu lấy mẫu lệch thời điểm, điều kiện triệt ISI tại các bội của $T$ không còn đủ.

#ans[Phổ dương từ $f_c-150$ kHz đến $f_c+150$ kHz, băng thông DSB 300 kHz.]
#key[Nhập $(1+0.5) times 200 div 2$ để lấy 150. Bấm $times 2$ và = để lấy 300. Khi đề đã cho kBd, không chia tiếp cho số bit/ký hiệu.]

// 7 · Introduction to Information Theory

= 7 · Lý thuyết thông tin và mã nguồn <l7>

== 7.1. Phân biệt thông tin, độ dài mã và tốc độ <t7-1>

Một nguồn phát ký hiệu $x_i$ với xác suất $p_i$. Nếu đã biết chắc kết quả thì khi nhận kết quả đó ta không học thêm điều gì. Một biến cố càng ít có khả năng xảy ra càng cho nhiều thông tin khi nó xảy ra. Lượng tin riêng (*self-information*) là

$ I(x_i)=log_a (1/p_i)=-log_a p_i, quad 0<p_i<=1. $

Cơ số 2 cho đơn vị bit, cơ số $e$ cho nat, cơ số 10 cho hartley. Với 16 kết quả đồng khả năng, mỗi kết quả mang $log_2 16=4$ bit. Với một đồng xu cân đối, mỗi mặt mang 1 bit. Tránh lấy logarit trực tiếp của 0. Khi tính trung bình, bỏ qua biến cố có xác suất 0. #src[7 · tr. 3–9]

#fig([Vị trí của mã nguồn và mã kênh. Lần theo hai hàng từ trái sang phải.])[
  #set text(11pt)
  #let box7(s) = block(
    width: 100%,
    inset: 6pt,
    stroke: 0.5pt + blue,
    fill: tint,
  )[#align(center)[#s]]
  #grid(
    columns: (1fr, 13pt, 1fr, 13pt, 1fr, 13pt, 1fr),
    row-gutter: 6pt,
    align: center + horizon,
    box7([Nguồn]),
    [→],
    box7([Mã hóa nguồn]),
    [→],
    box7([Mã hóa kênh]),
    [→],
    box7([Điều chế]),

    box7([Kênh có nhiễu]),
    [→],
    box7([Giải điều chế]),
    [→],
    box7([Giải mã kênh]),
    [→],
    box7([Giải mã nguồn \ và đưa tới đích]),
  )
]

Mã nguồn tận dụng các xác suất không đều để giảm số bit trung bình. Mã kênh thêm các bit có quy luật để máy thu phát hiện hoặc sửa lỗi. Bộ điều chế đổi các bit đã mã hóa thành dạng sóng thích hợp với kênh. Vì thế, tốc độ thông tin ở nguồn, tốc độ bit sau mã hóa và tốc độ ký hiệu điều chế có thể khác nhau.

Với nguồn rời rạc không nhớ (*discrete memoryless source*), xác suất của ký hiệu kế tiếp không phụ thuộc các ký hiệu trước. Gọi $M$ là số ký hiệu nguồn và $r$ là số ký hiệu nguồn phát trong một giây. Entropy đo lượng tin trung bình trên mỗi ký hiệu.

$ H(X)=E[I(X)]=sum_(i=1)^M p_i I(x_i)=-sum_(i=1)^M p_i log_2 p_i. $
$ 0<=H(X)<=log_2 M, quad R_"tin"=r H(X) quad ("bit/s"). $

Cận dưới ứng với nguồn chắc chắn, cận trên ứng với $p_i=1/M$. Với 32 kết quả đồng khả năng, $H=5$ bit/ký hiệu. Slide 12 dùng $R_s$ cho tốc độ thông tin. Trong Bài 5–6, cùng ký hiệu ấy thường chỉ *symbol rate* tính bằng baud. Hãy đọc đơn vị trước. #src[7 · tr. 8–12]

== 7.2. Nguồn nhị phân và điều kiện truyền <t7-2>

Đặt $P(1)=alpha$, $P(0)=1-alpha$. Thay hai xác suất vào tổng entropy.

$ H(X)=-alpha log_2 alpha-(1-alpha)log_2 (1-alpha). $

#fig(
  [Entropy nguồn nhị phân. Hoán đổi tên hai ký hiệu giữ nguyên độ bất định.],
)[
  #box(width: 438pt, height: 147pt)[
    #set text(10.5pt)
    #let point7(k) = {
      let p = k / 200
      let h = if k == 0 or k == 200 { 0 } else {
        -p * calc.log(p, base: 2) - (1 - p) * calc.log(1 - p, base: 2)
      }
      (40pt + k * 1.8pt, 115pt - 89pt * h)
    }
    #for j in (0, 1, 2, 3, 4) {
      let x = 40pt + j * 90pt
      place(top + left, dx: x, dy: 22pt, line(end: (0pt, 95pt), stroke: (
        paint: linecolor,
        thickness: 0.45pt,
        dash: "dashed",
      )))
      place(top + left, dx: x - 20pt, dy: 122pt, box(width: 40pt)[#align(
        center,
      )[#(str(j / 4))]])
    }
    #place(top + left, dx: 40pt, dy: 26pt, line(
      length: 360pt,
      stroke: 0.4pt + linecolor,
    ))
    #place(top + left, dx: 40pt, dy: 10pt, line(
      end: (0pt, 105pt),
      stroke: 0.65pt + ink,
    ))
    #place(top + left, dx: 40pt, dy: 115pt, line(
      length: 377pt,
      stroke: 0.65pt + ink,
    ))
    #place(top + left, dx: 3pt, dy: 1pt)[$H(X)$]
    #place(top + left, dx: 22pt, dy: 21pt)[1]
    #place(top + left, dx: 422pt, dy: 112pt)[$alpha$]
    #place(top + left, curve(
      curve.move(point7(0)),
      ..range(1, 201).map(k => curve.line(point7(k))),
      stroke: 1.25pt + blue,
    ))
    #place(top + left, dx: 217pt, dy: 23pt, circle(radius: 3pt, fill: blue))
    #place(top + left, dx: 171pt, dy: 5pt)[*Hai mặt đồng xác suất*]
  ]
]

*Kiểm tra khả năng truyền.* Nếu $C$ đã có đơn vị bit/s thì so sánh trực tiếp $r H(X)$ với $C$. Nếu $C$ là bit/ký hiệu kênh và kênh nhận $S$ ký hiệu/s thì dung lượng theo thời gian là $S C$. Theo cách phát biểu ở tr. 4 và 12–14, khi tốc độ tin thấp hơn dung lượng, có thể tìm cách mã hóa phù hợp. Với kênh có nhiễu, định lý về mã kênh nói đến xác suất lỗi có thể làm nhỏ tùy ý với mã thích hợp. Điều đó không bảo đảm một bộ mã cụ thể luôn giải đúng.

*Kiểm tra bộ mã đã chọn.* Một nhóm $n$ ký hiệu có xác suất bằng tích các xác suất thành phần khi các lần phát độc lập. Gọi $p_i$ là xác suất của nhóm thứ $i$ và $ell_i$ là số bit của từ mã gán cho nhóm ấy. Trường hợp *first extension* là $n=1$. Với $n=2$, một từ mã biểu diễn cả cặp.

$ overline(L)_n=sum_(i=1)^(M^n) p_i ell_i, quad H(X^n)=n H(X). $
$
  R_"mã"=r/n overline(L)_n, quad eta=(n H(X))/(overline(L)_n)=H(X)/(overline(L)_n/n).
$

So sánh $R_"mã"$ với tốc độ kênh. Dùng $overline(L)_n/n$ khi hỏi *bits per original message*. Dùng $overline(L)_n$ khi hỏi *bits per codeword*. Hiệu suất là tỉ số không thứ nguyên, nhân 100 khi ghi phần trăm. Với mã tiền tố nhị phân, $overline(L)_n/n>=H(X)$. Có thể xảy ra dấu bằng, như Bài 7.7. #src[7 · tr. 15–22]

== 7.3. Ví dụ trên lớp · Vì sao phải ghép ba ký hiệu <t7-3>

Nguồn phát $A,B$ với xác suất 0,9 và 0,1. Tốc độ nguồn $r=3.5$ ký hiệu/s. Kênh nhận 2 ký hiệu nhị phân/s, mỗi ký hiệu 1 bit. Tốc độ truyền trực tiếp $3.5$ bit/s vượt dung lượng 2 bit/s. Tính lượng tin để kiểm tra xem nén nguồn có thể giải quyết được hay không.

$ H=-0.9log_2 0.9-0.1log_2 0.1 approx 0.468996, $
$ R_"tin"=3.5 times 0.468996 approx 1.64149 " bit/s"<2 " bit/s". $

*Bậc một.* Hai từ 0 và 1 đều dài 1, nên $overline(L)_1=0.9+0.1=1$. Tốc độ vẫn là 3,5 bit/s.

*Bậc hai.* Chẳng hạn $P(A B)=0.9 times 0.1=0.09$. Bảng sau cho thấy vì sao cần nhân từng độ dài với xác suất trước khi cộng.

#tab(
  [Mã nguồn bậc hai theo ví dụ tr. 17],
  (1fr, 1fr, 1fr, 1fr, 1fr),
  [Nhóm],
  [$p_i$],
  [Mã],
  [$ell_i$],
  [$p_i ell_i$],
  [AA],
  [0,81],
  [0],
  [1],
  [0,81],
  [AB],
  [0,09],
  [10],
  [2],
  [0,18],
  [BA],
  [0,09],
  [110],
  [3],
  [0,27],
  [BB],
  [0,01],
  [111],
  [3],
  [0,03],
)
$ overline(L)_2=0.81+0.18+0.27+0.03=1.29 " bit/cặp". $
$ R_"mã"=(3.5/2) times 1.29=2.2575 " bit/s">2 " bit/s". $

*Bậc ba.* Có tám nhóm. Các nhóm có cùng số chữ A có cùng xác suất, nhưng vẫn phải giữ đúng nhãn từ mã.

#tab(
  [Bảng ghép ba ký hiệu theo tr. 19],
  (1.5fr, 1.6fr, 2.4fr, 1.55fr),
  [Nhóm],
  [Xác suất mỗi nhóm],
  [Mã theo thứ tự nhóm],
  [Tổng $p_i ell_i$],
  [AAA],
  [$0.9^3=0.729$],
  [0],
  [0,729],
  [AAB, ABA, BAA],
  [$0.9^2 dot 0.1=0.081$],
  [100, 101, 110],
  [$3 dot 0.081 dot 3$],
  [ABB, BAB, BBA],
  [$0.9 dot 0.1^2=0.009$],
  [11100, 11101, 11110],
  [$3 dot 0.009 dot 5$],
  [BBB],
  [$0.1^3=0.001$],
  [11111],
  [0,005],
)
$ overline(L)_3=0.729+0.729+0.135+0.005=1.598 " bit/nhóm". $
$
  overline(L)_3/3 approx 0.53267, quad R_"mã"=3.5 times 1.598/3 approx 1.86433 " bit/s".
$

Như vậy bậc ba đã truyền được. Tăng bậc ghép giúp độ dài trên mỗi ký hiệu tiến gần entropy khi dùng mã tốt, nhưng số mục trong bảng tăng từ $M$ lên $M^n$. Máy phát còn phải đợi đủ nhóm và máy thu phải giải mã nhiều từ hơn. Với bảng chữ lớn có thể phối hợp Huffman với mã độ dài cố định. #src[7 · tr. 13–22, 28]

== 7.4. Dựng và đọc hai loại mã tiền tố <t7-4>

*Mã tiền tố* (*prefix code*) không có từ mã nào là phần đầu của một từ khác. Khi giải, đọc từ trái sang phải, dừng ngay khi gặp từ mã hoàn chỉnh rồi trở lại gốc. Một bộ mã có thể có nhiều cách gán 0 và 1. Khi đối chiếu đáp án, kiểm tra tiền tố, số bit từng từ và độ dài trung bình.

*Shannon–Fano.* Xếp xác suất giảm dần. Chọn ranh giới liên tiếp sao cho tổng xác suất hai nhóm gần nhau nhất. Gán 0 cho nhóm trên và 1 cho nhóm dưới. Trong từng nhóm, tiếp tục chia theo chính tổng xác suất của nhóm đó, đến khi mỗi nhánh chỉ còn một ký hiệu. Đọc các bit theo thứ tự chia.

*Huffman.* Ghép hai trọng số nhỏ nhất, ghi tổng và đưa tổng trở lại danh sách đúng vị trí. Lặp đến khi còn tổng 1. Gán 0 và 1 cho hai nhánh ở mỗi nút.

Khi truy ngược, đọc bit từ gốc đến lá. Nếu hai trọng số bằng nhau, có thể hoán đổi hai nhánh nhưng phải giữ đúng nhãn đã gán trên cây. #src[7 · tr. 23–28]

#tab(
  [Cùng một nguồn trong hai bảng của bài giảng, tr. 24 và 27],
  (1fr, 1fr, 1.45fr, 1.15fr, 0.7fr, 1fr),
  [Ký hiệu],
  [$p_i$],
  [Shannon–Fano],
  [Huffman],
  [$ell_i$],
  [$p_i ell_i$],
  [$U_1$],
  [0,34],
  [00],
  [00],
  [2],
  [0,68],
  [$U_2$],
  [0,23],
  [01],
  [10],
  [2],
  [0,46],
  [$U_3$],
  [0,19],
  [10],
  [11],
  [2],
  [0,38],
  [$U_4$],
  [0,10],
  [110],
  [011],
  [3],
  [0,30],
  [$U_5$],
  [0,07],
  [1110],
  [0100],
  [4],
  [0,28],
  [$U_6$],
  [0,06],
  [11110],
  [01010],
  [5],
  [0,30],
  [$U_7$],
  [0,01],
  [11111],
  [01011],
  [5],
  [0,05],
) <check7>

Với Shannon–Fano, lần chia đầu là $0.57$ và $0.43$. Nhánh dưới tách tiếp $0.19$ và $0.24$, rồi $0.10$ và $0.14$. Với Huffman, các tổng ghép theo thứ tự là $0.07,0.14,0.24,0.42,0.58,1$. Hai bảng có cùng phân bố độ dài.

$ overline(L)=0.68+0.46+0.38+0.30+0.28+0.30+0.05=2.45. $
$ H(U) approx 0.529174+0.487668+0.455226+0.332193 $
$ +0.268555+0.243534+0.066439 approx 2.38279. $

#ans[Từ bảng xác suất và từ mã tr. 24, $eta=2.382788/2.45 approx 97.26%$. Trang 25 ghi $2.41$, $2.37$ và $0.98$. Khi đề cho bảng, hãy tính theo từng hàng của chính bảng đó. Chênh lệch độ dài trung bình không do làm tròn.]

== 7.5. Bài tập về tốc độ tin và mã hóa nguồn <ex7>

=== Bài 7.1 · Bốn thông báo đồng xác suất <p7-1>

Mỗi giây phát 10 thông báo. Mỗi thông báo có xác suất $1/4$, nên $I_i=-log_2(1/4)=2$ bit. Entropy $H=4 times (1/4) times 2=2$ bit/thông báo. Vì vậy $R_min=10 times 2=20$ bit/s.

#ans[*20 bit/s.* Bốn từ 00, 01, 10, 11 đều dài 2 bit nên đạt đúng cận này.]

=== Bài 7.2 · Bốn thông báo không đồng xác suất <p7-2>

Các xác suất là $1/2,1/6,1/6,1/6$, tổng bằng 1. Tốc độ nguồn vẫn là 10 ký hiệu/s. Một lần xuất hiện A mang 1 bit, còn B, C, D mỗi lần mang $log_2 6$ bit. Gộp ba số hạng giống nhau.

$ H=1/2 log_2 2+3 times 1/6 log_2 6=1/2+1/2 log_2 6 approx 1.792481. $
$ R_min=10H approx 17.9248 " bit/s". $

#ans[Cận lý thuyết xấp xỉ *17,925 bit/s*. Nếu bắt buộc từ mã cố định cho từng ký hiệu, vẫn cần 2 bit/thông báo, tức 20 bit/s.]
#key[Tính $(0.5+0.5 times ln(6) div ln(2)) times 10$. Đừng làm tròn entropy thành 2 trước khi nhân.]

=== Bài 7.3 · Mã Shannon–Fano cho sáu thông báo <p7-3>

*Bước 1.* Xếp từ bảng gốc A, B, C, D, E, F sang A, D, E, F, C, B. Hai ký hiệu 0,3 cùng thuộc nhánh đầu vì ranh giới $0.6 ∣ 0.4$ gần cân bằng hơn $0.3 ∣ 0.7$.

*Bước 2.* Tách A và D trong nhánh 0. Ở nhánh 1, E có 0,2 bằng tổng F, C, B nên E nhận 10. Tiếp theo tách F có 0,1 khỏi C và B có tổng 0,1. Cuối cùng tách C khỏi B.

#tab(
  [Từ mã, độ dài và lượng tin đóng góp trong Bài 7.3],
  (0.8fr, 0.7fr, 1.15fr, 0.65fr, 1fr, 1.5fr),
  [Nguồn],
  [$p_i$],
  [Mã],
  [$ell_i$],
  [$p_i ell_i$],
  [$-p_i log_2 p_i$],
  [A],
  [0,30],
  [00],
  [2],
  [0,60],
  [0,521090],
  [D],
  [0,30],
  [01],
  [2],
  [0,60],
  [0,521090],
  [E],
  [0,20],
  [10],
  [2],
  [0,40],
  [0,464386],
  [F],
  [0,10],
  [110],
  [3],
  [0,30],
  [0,332193],
  [C],
  [0,09],
  [1110],
  [4],
  [0,36],
  [0,312654],
  [B],
  [0,01],
  [1111],
  [4],
  [0,04],
  [0,066439],
)

*Bước 3.* Cộng theo từng cột, dùng số chưa làm tròn ở phép tính cuối. Chẳng hạn riêng C góp $0.09 times 4=0.36$ vào độ dài và $-0.09log_2 0.09 approx 0.312654$ vào entropy.

$ overline(L)=0.6+0.6+0.4+0.3+0.36+0.04=2.30. $
$ H approx 2.217850, quad eta=H/overline(L) approx 0.964283. $
#ans[*2,30 bit/từ mã, hiệu suất 96,43%.* Đọc thử 0011010 thành 00, 110, 10 tức A, F, E.]
#key[Tính tổng $-(2 times 0.3 ln(0.3)+0.2 ln(0.2)+0.1 ln(0.1)+0.09 ln(0.09)+0.01 ln(0.01))$ rồi chia cho $ln(2)$. Dùng Ans chia 2,3 và nhân 100.]

=== Bài 7.4 · Nguồn 2,1 Mbit/s qua kênh 2 Mbit/s <p7-4>

*(a) Xét khả năng truyền.* Mỗi bit thô là một ký hiệu nguồn, với $P(1)=0.8$ và $P(0)=0.2$. Truyền nguyên luồng sẽ vượt 2 Mbit/s. Tính tốc độ tin thật sự.

$ H=-0.8log_2 0.8-0.2log_2 0.2 approx 0.721928. $
$ R_"tin"=2.1 times 0.721928 approx 1.51605 " Mbit/s"<2 " Mbit/s". $

*(b) Chọn mã cụ thể.* Mã từng ký hiệu phải dùng ít nhất 1 bit mỗi lần nên chưa đủ. Giả sử các lần phát độc lập như mô hình nguồn không nhớ trên lớp. Ghép cặp, nhân xác suất và dùng Huffman. Ghép $0.04+0.16=0.20$, rồi $0.16+0.20=0.36$, cuối cùng $0.36+0.64=1$.

#tab(
  [Huffman bậc hai cho nguồn nhị phân lệch xác suất],
  (1fr, 1.6fr, 1fr, 1fr, 1fr),
  [Cặp],
  [$p_i$],
  [Từ mã],
  [$ell_i$],
  [$p_i ell_i$],
  [11],
  [$0.8^2=0.64$],
  [0],
  [1],
  [0,64],
  [10],
  [$0.8 dot 0.2=0.16$],
  [10],
  [2],
  [0,32],
  [01],
  [$0.2 dot 0.8=0.16$],
  [110],
  [3],
  [0,48],
  [00],
  [$0.2^2=0.04$],
  [111],
  [3],
  [0,12],
)

$ overline(L)_2=0.64+0.32+0.48+0.12=1.56 " bit/cặp". $
$ R_"mã"=(2.1/2) times 1.56=1.638 " Mbit/s"<2 " Mbit/s". $

*(c) Tính hiệu suất.* Tử số phải là entropy của cả cặp, $H(X^2)=2H(X)$. Mẫu số là độ dài trung bình của một từ mã đại diện cho cặp.

#ans[Truyền được sau nén. Với mã trên, $eta=(2 times 0.721928)/1.56 approx 92.55%$. Kiểm tra $1.51605<1.638<2$ theo Mbit/s.]
#key[Tính $-(0.8ln(0.8)+0.2ln(0.2)) div ln(2)$ và lưu vào A. Dùng $2.1 times A$ để kiểm tra nguồn, $2 times A div 1.56 times 100$ để tính hiệu suất.]

=== Bài 7.5 · Huffman cho cùng nguồn với Bài 7.3 <p7-5>

*Bước 1.* Bắt đầu từ hai xác suất nhỏ nhất. Mỗi lần ghép xong phải xếp lại tổng vào danh sách. Gọi $U,V,W,Z$ là các nút tạm.

#tab(
  [Năm lần ghép của cây Huffman],
  (0.6fr, 1.7fr, 2.25fr),
  [Lần],
  [Hai nhánh được ghép],
  [Trọng số còn lại, từ nhỏ đến lớn],
  [1],
  [$U=B+C=0.10$],
  [0,10 · 0,10 · 0,20 · 0,30 · 0,30],
  [2],
  [$V=F+U=0.20$],
  [0,20 · 0,20 · 0,30 · 0,30],
  [3],
  [$W=E+V=0.40$],
  [0,30 · 0,30 · 0,40],
  [4],
  [$Z=A+D=0.60$],
  [0,40 · 0,60],
  [5],
  [$W+Z=1$],
  [1],
)

*Bước 2.* Gán nhánh $W$ là 0, nhánh $Z$ là 1. Trong $W$, chọn E là 0 và $V$ là 1. Trong $V$, chọn F là 0 và $U$ là 1. Tách B và C bằng 0 và 1. Trong $Z$, chọn A là 0 và D là 1.

#let tree7 = box(width: 434pt, height: 165pt)[
  #set text(10.5pt)
  #let pos = (
    (18, 80),
    (112, 43),
    (112, 128),
    (205, 17),
    (205, 77),
    (300, 54),
    (300, 116),
    (399, 94),
    (399, 143),
    (205, 113),
    (205, 150),
  )
  #for (i, j, s) in (
    (0, 1, 0),
    (0, 2, 1),
    (1, 3, 0),
    (1, 4, 1),
    (4, 5, 0),
    (4, 6, 1),
    (6, 7, 0),
    (6, 8, 1),
    (2, 9, 0),
    (2, 10, 1),
  ) {
    let (a, b) = pos.at(i)
    let (c, d) = pos.at(j)
    place(top + left, line(
      start: (a * 1pt, b * 1pt),
      end: (c * 1pt, d * 1pt),
      stroke: 0.8pt + blue,
    ))
    place(top + left, dx: (a + c) * 0.5pt - 5pt, dy: (b + d) * 0.5pt - 6pt, box(
      width: 10pt,
      fill: white,
    )[#align(center)[#s]])
  }
  #for (i, s) in (
    "1",
    "W  0,40",
    "Z  0,60",
    "E  00",
    "V  0,20",
    "F  010",
    "U  0,10",
    "B  0110",
    "C  0111",
    "A  10",
    "D  11",
  ).enumerate() {
    let (x, y) = pos.at(i)
    let w = if i == 0 { 29pt } else { 53pt }
    place(top + left, dx: x * 1pt - w / 2, dy: y * 1pt - 8pt, box(
      width: w,
      inset: 3pt,
      fill: if i in (0, 1, 2, 4, 6) { tint } else { white },
      stroke: 0.55pt + ink,
    )[#align(center)[#s]])
  }
]
#fig(
  [Cây Huffman của sáu thông báo. Đọc từ trái sang phải để lấy từ mã ở lá.],
)[#tree7]

*Bước 3.* A, D, E có độ dài 2, F dài 3, B và C dài 4. Xác suất không đổi so với Bài 7.3 nên giữ nguyên entropy.

$ overline(L)=2(0.3+0.3+0.2)+3 times 0.1+4(0.01+0.09)=2.3. $
#ans[$H approx 2.217850$ bit/ký hiệu, $eta=2.217850/2.3 approx 96.43%$. Hai thuật toán cho cùng độ dài ở nguồn này. Các từ mã có thể khác.]

=== Bài 7.6 · Nguồn phát một thông báo mỗi microgiây <p7-6>

*(a)* Xác suất lần lượt là $0.4,0.3,0.2,0.1$. Lấy logarit cơ số 2 và tính riêng từng đóng góp.

$ H=-0.4log_2 0.4-0.3log_2 0.3-0.2log_2 0.2-0.1log_2 0.1 $
$ H approx 0.528771+0.521090+0.464386+0.332193=1.84644. $

*(b)* Chu kỳ phát $T=1$ µs $=10^(-6)$ s nên $r=1/T=10^6$ ký hiệu/s. Suy ra $R_"tin"=10^6 times 1.846439 approx 1.84644 times 10^6$ bit/s.

#ans[*1,84644 bit/thông báo* và *1,84644 Mbit/s*. Kết quả nhỏ hơn mức 2 Mbit/s của bốn ký hiệu đồng xác suất.]
#key[Tính tổng bốn tích $p_i ln(p_i)$, đổi dấu và chia $ln 2$. Sau dấu =, bấm nhân với $10^6$ nếu đáp án có đơn vị bit/s.]

=== Bài 7.7 · Bảy xác suất là lũy thừa của một nửa <p7-7>

*Bước 1.* Đặt tên A đến G theo thứ tự đề cho. Kiểm tra tổng bằng $(32+16+8+4+2+1+1)/64=1$. Vì $-log_2(2^(-j))=j$, lượng tin riêng là 1, 2, 3, 4, 5, 6, 6 bit.

$ H=(32+32+24+16+10+6+6)/64=126/64=1.96875. $

*Bước 2.* Gộp hai xác suất $1/64$ thành $1/32$. Ghép với $1/32$ đang có để được $1/16$. Mỗi lần tiếp theo lại có hai trọng số bằng nhau, cho các tổng $1/8,1/4,1/2,1$. Gán bit 0 cho lá được tách ra ở mỗi mức, 1 cho nhánh tiếp tục đi sâu.

#tab(
  [Mã Huffman đạt entropy ngay ở bậc một],
  (1.05fr, 1fr, 1.4fr, 1fr, 1.2fr),
  [Ký hiệu],
  [$p_i$],
  [Mã],
  [$ell_i$],
  [$64p_i ell_i$],
  [A],
  [$1/2$],
  [0],
  [1],
  [32],
  [B],
  [$1/4$],
  [10],
  [2],
  [32],
  [C],
  [$1/8$],
  [110],
  [3],
  [24],
  [D],
  [$1/16$],
  [1110],
  [4],
  [16],
  [E],
  [$1/32$],
  [11110],
  [5],
  [10],
  [F],
  [$1/64$],
  [111110],
  [6],
  [6],
  [G],
  [$1/64$],
  [111111],
  [6],
  [6],
)

*Bước 3.* Từng độ dài bằng lượng tin riêng nên $overline(L)=126/64=1.96875$ bit/từ mã. Hiệu suất $H/overline(L)=1$. Không cần ghép nguồn để nâng hiệu suất trong ví dụ này.

#ans[*100%*. Giữ hai số hạng cuối cùng vì F và G là hai thông báo riêng biệt.]

=== Bài 7.8 · Tìm mã nhị phân gọn cho bốn ký hiệu <p7-8>

*(a)* Các xác suất của A, B, C, D lần lượt là $0.5,0.3,0.1,0.1$. Hai hạng cuối giống nhau. Ta tính

$ H=-0.5log_2 0.5-0.3log_2 0.3-2 times 0.1log_2 0.1 $
$ H approx 0.5+0.521090+2 times 0.332193=1.685475 " bit/ký hiệu". $

*(b)* Ghép C và D thành 0,2. Ghép nút đó với B thành 0,5. Ghép với A thành 1. Đọc ngược cây cho A → 0, B → 10, C → 110, D → 111.

$ overline(L)=0.5 times 1+0.3 times 2+2 times 0.1 times 3=1.7. $
$ eta=1.685475/1.7 approx 99.15%. $

#ans[Độ dài trung bình 1,7 bit/từ mã. Với một thông báo mỗi µs, tốc độ sau mã hóa là 1,7 Mbit/s, lớn hơn một chút so với tốc độ tin 1,685475 Mbit/s.]
#key[Nhập $-(0.5ln(0.5)+0.3ln(0.3)+0.2ln(0.1)) div ln(2)$, sau đó dùng Ans chia 1,7 và nhân 100.]

=== Bài 7.9 · Ba thông báo đồng xác suất và nguồn bậc hai <p7-9>

*(a)* Mỗi xác suất bằng $1/3$, nên $H(X)=log_2 3 approx 1.584963$ bit/thông báo.

*(b)* Ghép hai thông báo B và C thành $2/3$ rồi ghép với A. Chọn A → 0, B → 10, C → 11. Từ đó

$ overline(L)_1=(1+2+2)/3=5/3, quad eta_1=(log_2 3)/(5/3) approx 95.10%. $

*(c) Mở rộng bậc hai.* Có $3^2=9$ cặp độc lập, mỗi cặp có xác suất $1/9$. Tạm dùng trọng số nguyên bằng 9 lần xác suất để không phải viết mẫu số ở từng bước. Ghép tám lá thành bốn nút trọng số 2, còn một lá trọng số 1. Danh sách còn $1,2,2,2,2$. Ghép tiếp $1+2=3$, $2+2=4$, $2+3=5$ rồi $4+5=9$.

#tab(
  [Một bảng mã tiền tố cho chín cặp đồng xác suất],
  (1fr, 1fr, 1fr, 1fr),
  [Ký hiệu đầu],
  [Ký hiệu sau A],
  [Ký hiệu sau B],
  [Ký hiệu sau C],
  [A],
  [AA → 000],
  [AB → 001],
  [AC → 010],
  [B],
  [BA → 011],
  [BB → 100],
  [BC → 101],
  [C],
  [CA → 110],
  [CB → 1110],
  [CC → 1111],
)

Có bảy từ dài 3 và hai từ dài 4. Nhánh 111 đã tách đôi nên 111 không được dùng làm từ mã riêng. Entropy của một cặp là $2log_2 3$.

$ overline(L)_2=(7 times 3+2 times 4)/9=29/9 approx 3.22222 " bit/cặp". $
$ overline(L)_2/2=29/18 approx 1.61111 " bit/thông báo". $
$ eta_2=(2log_2 3)/(29/9) approx 98.38%. $

#ans[Hiệu suất tăng từ 95,10% lên 98,38%. Trên mỗi thông báo, số bit tiết kiệm là $5/3-29/18=1/18$.]
#key[Nhập $2 times ln(3) div ln(2) div (29 div 9) times 100$. Nếu kết quả chỉ gần 49%, kiểm tra hệ số 2 của entropy cặp.]

// 8a và 8b · Linear Block Codes and Convolutional Codes

= 8a · Mã khối tuyến tính <l8a>

== 8a.1. Mã kênh và độ lợi mã hóa <t8a-1>

Mã nguồn giảm phần dư thừa của dữ liệu. *Mã kênh* (_channel coding_) thêm các bit kiểm tra có quy luật để bên thu nhận biết hoặc sửa lỗi do nhiễu, can nhiễu và pha đinh. Ở máy phát, dữ liệu sau định dạng và mã hóa nguồn đi qua bộ mã hóa kênh, tạo dạng xung rồi điều chế sóng mang. Ở máy thu, giải điều chế, lấy mẫu và quyết định tạo ra dãy bit đưa vào bộ giải mã kênh. Sau đó mới giải mã nguồn và khôi phục định dạng. #src[8a · tr. 3–6]

#tab(
  [Cách bên thu xử lý gói tin có lỗi],
  (1.1fr, 1.6fr, 3fr),
  [Cơ chế],
  [Đường truyền],
  [Quyết định],
  [ARQ],
  [Có phản hồi, song công],
  [Kiểm tra lỗi. Trả ACK khi chấp nhận, NACK khi yêu cầu phát lại gói vừa nhận.],
  [FEC],
  [Dùng được trên đường đơn công],
  [Tự sửa trong khả năng của mã. Không cần yêu cầu phát lại để thực hiện bước này.],
  [Hybrid ARQ],
  [Có phản hồi, song công],
  [Kết hợp sửa lỗi với kiểm tra và yêu cầu phát lại khi cần.],
)

*Automatic Repeat Request* cần mã phát hiện lỗi. *Forward Error Correction* cần mã sửa lỗi. Với cùng tốc độ dữ liệu hữu ích, bộ mã thêm bit làm tăng tốc độ bit trên đường truyền. Nếu giữ cách điều chế và hệ số roll-off, băng thông cần thiết cũng tăng.

*Độ lợi mã hóa* (_coding gain_). Trên đồ thị xác suất lỗi bit $P_B$ theo $E_b/N_0$, kẻ đường ngang ở mức lỗi đề cho. Đọc hoành độ của đường không mã hóa (u) và có mã hóa (c) theo dB rồi trừ theo thứ tự
$ G_"dB" = (E_b / N_0)_(u, "dB") - (E_b / N_0)_(c, "dB"). $
Ở cùng $P_B$, đường nằm bên trái cần ít năng lượng trên mỗi bit hơn so với mật độ phổ công suất nhiễu $N_0$. Trong hình cuối bài, ở vùng lỗi thấp, từng nhóm QPSK và 8-PSK có thứ tự từ trái sang phải là Hamming $(15,11)$, Hamming $(7,4)$ và không mã hóa. Chỉ so độ lợi giữa các đường *cùng điều chế* tại cùng mức lỗi. Khi hai đường cắt nhau, độ lợi tại giao điểm bằng 0. #src[8a · tr. 6, 39]

== 8a.2. Từ bit thông tin đến từ mã <t8a-2>

Một khối $k$ bit thông tin tạo ra một từ mã (_codeword_) gồm $n$ bit. Có $2^k$ từ mã hợp lệ trong $2^n$ dãy có thể nhận. Mỗi khối tăng thêm $n-k$ bit. Đặt $R_c$ là tỉ lệ mã (_code rate_), $R_"in"$ là tốc độ bit vào bộ mã hóa và $R_"out"$ là tốc độ bit ra. Khi đã tính cả bit đệm ở đầu vào,
$ R_c = k/n, quad R_"out" = R_"in"/R_c = n/k R_"in". $

Trong trường nhị phân $"GF"(2)$, cộng và trừ đều là XOR, phép nhân là AND. Tổng bằng 1 khi số bit 1 là lẻ. Tích bằng 1 chỉ khi cả hai bit đều bằng 1. Chẳng hạn $1 xor 1 xor 1 = 1$. #src[8a · tr. 7–13]

*Nhân với ma trận sinh* (_generator matrix_). Ma trận $G$ cỡ $k times n$ có $k$ hàng $V_i$ độc lập tuyến tính. Viết $m$ thành hàng. XOR các hàng $V_i$ có $m_i=1$.
$ U = m G = m_1 V_1 xor m_2 V_2 xor dots xor m_k V_k. $

*Tính tuyến tính.* Trọng số Hamming $w(U)$ đếm số bit 1. Khoảng cách Hamming $d(U,V)$ đếm số vị trí khác nhau. XOR hai từ mã cho một từ mã, kể cả $U xor U=0$. Vì $U xor V != 0$ khi $U != V$, chỉ xét các từ mã *khác 0* khi tìm trọng số nhỏ nhất.
$
  d(U,V) = w(U xor V), quad d_min = min_(i != j) d(U_i, U_j) = min_(U != 0) w(U).
$
$ e_"max" = d_min - 1, quad t = floor((d_min - 1)/2). $

Với $d_min=3$, mã bảo đảm phát hiện hai lỗi (_detectable errors_) hoặc sửa một lỗi (_correctable error_). Nếu cứ sửa theo giả thiết một lỗi, hai lỗi có thể làm bộ giải mã chọn nhầm từ mã.

== 8a.3. Kiểm tra chẵn lẻ, bảng chuẩn và syndrome <t8a-3>

*Mã hệ thống* (_systematic code_) giữ nguyên $k$ bit dữ liệu ở đầu hoặc cuối. Khi $G$ có ma trận đơn vị $I_k$ bên phải, phần còn lại là $P$ cỡ $k times (n-k)$. Ma trận kiểm tra chẵn lẻ $H$ (_parity-check matrix_) có $n-k$ hàng độc lập và $n$ cột. #src[8a · tr. 13–20]
$
  G = [P thick bar.v thick I_k], quad H = [I_(n-k) thick bar.v thick P^T], quad G H^T = 0.
$
$ U = (p_1, dots, p_(n-k), m_1, dots, m_k), quad U H^T = m G H^T = 0. $

Trong $r=U xor e$, mỗi bit 1 của $e$ đánh dấu một vị trí bị đảo. Hội chứng lỗi (_syndrome_) chỉ phụ thuộc vào mẫu lỗi $e$.
$ S = r H^T = U H^T xor e H^T = e H^T. $

*Tính nhanh.* Lấy XOR các cột của $H$ ở những vị trí $r_i = 1$ để suy ra $S^T$. Nếu đúng một bit $j$ bị đảo, $S^T$ trùng cột thứ $j$ của $H$. Chỉ số bit phải đếm theo thứ tự cột thực tế. Không mặc định số nhị phân của syndrome là chỉ số bit.

*Lập bảng chuẩn* (_standard array_). Hàng đầu chứa $2^k$ từ mã, bắt đầu bằng từ toàn 0. Chọn dãy chưa xuất hiện có trọng số nhỏ nhất làm phần tử đầu lớp (_coset leader_). XOR với từng từ mã để tạo hàng mới. Lập đủ $2^(n-k)$ hàng. Mỗi hàng có cùng syndrome. Tìm $r$ rồi đọc từ mã ở đầu cột, hoặc tra syndrome lấy $hat(e)$ để tính
$ hat(U) = r xor hat(e) = U xor (e xor hat(e)). $

Chỉ sửa đúng khi $hat(e)=e$. Nếu $S=0$, kết luận *không phát hiện lỗi*. Một mẫu lỗi khác 0 vốn là từ mã hợp lệ cũng cho $S=0$.

#pagebreak(weak: true)
=== Bài 8.1 · Mã (6, 3) và sửa một bit <p8-1>

*Đọc ma trận trước khi chọn phép tính.* Đề ghi _nonsystematic_, nhưng ba cột cuối của ma trận in trong đề tạo thành $I_3$. Theo định nghĩa ở trang 13, ba bit cuối chính là bản tin. Giữ nguyên thứ tự các cột, tách $P$ rồi ghép $I_3$ với $P^T$.
$
  G = mat(delim: "[", augment: #3, 1, 1, 0, 1, 0, 0; 0, 1, 1, 0, 1, 0; 1, 0, 1, 0, 0, 1), quad
  H = mat(delim: "[", augment: #3, 1, 0, 0, 1, 0, 1; 0, 1, 0, 1, 1, 0; 0, 0, 1, 0, 1, 1).
$

Đọc theo hàng của $H$ cho ba phép tính tiện kiểm tra lại bằng tay.
$
  S = (r_1 xor r_4 xor r_6, quad r_2 xor r_4 xor r_5, quad r_3 xor r_5 xor r_6).
$

#tab(
  [Bảng chuẩn mã (6, 3). Hàng đầu tiên sau tiêu đề là các từ mã],
  (0.8fr,) + (1fr,) * 8,
  [$S$],
  [$000$],
  [$100$],
  [$010$],
  [$110$],
  [$001$],
  [$101$],
  [$011$],
  [$111$],
  [$000$],
  [000000],
  [110100],
  [011010],
  [101110],
  [101001],
  [011101],
  [110011],
  [000111],
  [$101$],
  [000001],
  [110101],
  [011011],
  [101111],
  [101000],
  [011100],
  [110010],
  [000110],
  [$011$],
  [000010],
  [110110],
  [011000],
  [101100],
  [101011],
  [011111],
  [110001],
  [000101],
  [$110$],
  [000100],
  [110000],
  [011110],
  [101010],
  [101101],
  [011001],
  [110111],
  [000011],
  [$001$],
  [001000],
  [111100],
  [010010],
  [100110],
  [100001],
  [010101],
  [111011],
  [001111],
  [$010$],
  [010000],
  [100100],
  [001010],
  [111110],
  [111001],
  [001101],
  [100011],
  [010111],
  [$100$],
  [100000],
  [010100],
  [111010],
  [001110],
  [001001],
  [111101],
  [010011],
  [100111],
  [$111$],
  [010001],
  [100101],
  [001011],
  [111111],
  [111000],
  [001100],
  [100010],
  [010110],
)

Tiêu đề mỗi cột sau $S$ là bản tin $m$. Cột $000$ cho mẫu lỗi đại diện. Chẳng hạn, ở hàng $S = 011$ và cột $100$, ta có $000010 xor 110100 = 110110$. Kiểm tra lại ô này bằng XOR vì bảng trên slide 18 in $110111$. Từ hàng $S=000$, các trọng số khác 0 là $3,3,4,3,4,4,3$, nên $d_min = 3$, $e_"max" = 2$ và $t = 1$. Hàng $111$ chọn $010001$ theo bảng syndrome của bài giảng. Mẫu này có hai lỗi, ngoài khả năng sửa lỗi được bảo đảm. #src[8a · tr. 12, 15–20]

*(a) Mã hóa.* Với $m=100$, chỉ có $m_1 = 1$. Do đó
$ U = 1 V_1 xor 0 V_2 xor 0 V_3 = V_1 = 110100. $

*(b) Thu $r = 110100$.* Ba vị trí có bit 1 là 1, 2, 4. XOR ba cột tương ứng của $H$ cho $S = 100 xor 010 xor 110 = 000$. Từ nhận trùng từ đã phát ở câu (a). Giữ nguyên $110100$ và lấy ba bit cuối $100$.

*(c) Thu $r = 110110$.* Có thêm vị trí 5 mang bit 1. Khi đó
$ S = 100 xor 010 xor 110 xor 011 = 011. $
Syndrome trùng cột 5, nên đảo bit thứ 5 tính từ trái.
$ hat(e) = 000010, quad hat(U) = 110110 xor 000010 = 110100. $
#ans[Cả hai lần thu cho $hat(m)=100$. Câu (c) có $hat(U) H^T=000$ và $d(r,hat(U))=1$.]

#pagebreak(weak: true)
=== Kiểm tra kết quả bằng bảng syndrome <v8a-0>

Trong Bài 8a, từ trang PDF 14, số in ở góc dưới của slide lớn hơn số trang PDF hai đơn vị. Ví dụ sửa lỗi dưới đây nằm ở trang PDF 19, tức slide 21.

*Ví dụ trong bài giảng.* Phát $101110$, thu $001110$. Lấy cột 3, 4, 5 cho $S = 001 xor 110 xor 011 = 100$. Đảo bit 1, được $001110 xor 100000 = 101110$, đọc $m = 110$. Đoạn mô phỏng thực hiện cùng ba việc bằng phép AND và XOR khi nhân với $H^T$, tra bảng lỗi rồi XOR để sửa. #src[8a · tr. 19–20]

#key[Trong Base-N, chọn BIN. Nhập 110110, chọn phép xor trong OPTN, nhập 10 rồi nhấn =. Kết quả có sáu bit cuối 110100. Máy có thể bỏ các số 0 bên trái khi nhập, nên luôn khôi phục đúng độ dài khối.]

== 8a.4. Mã Hamming và vị trí của bit kiểm tra <t8a-4>

Mã Hamming là mã khối tuyến tính hoàn hảo (_perfect code_). Dùng $m >= 2$ bit kiểm tra, lấy mỗi bộ $m$ bit khác 0 đúng một lần làm cột của $H$. Mọi syndrome khác 0 ứng với đúng một vị trí lỗi đơn. Cùng với trường hợp không lỗi, có $1 + n = 2^m$ khả năng. Ở đây $m$ là số bit kiểm tra, không phải vectơ bản tin. #src[8a · tr. 21–24]
$ n = 2^m - 1, quad k = 2^m - 1 - m, quad n-k = m, quad t = 1. $

Với $m=3$, ta có $n=7$, $k=4$. Đọc các cột của $H$ theo thứ tự $100,010,001,011,101,110,111$, lấy ba cột đầu làm $I_3$, bốn cột sau làm $P^T$. Chuyển vị phần này rồi ghép thêm $I_4$ để dựng $G$.
$
  H = mat(delim: "[", augment: #3, 1, 0, 0, 0, 1, 1, 1; 0, 1, 0, 1, 0, 1, 1; 0, 0, 1, 1, 1, 0, 1),
$
$
  G = mat(delim: "[", augment: #3, 0, 1, 1, 1, 0, 0, 0; 1, 0, 1, 0, 1, 0, 0; 1, 1, 0, 0, 0, 1, 0; 1, 1, 1, 0, 0, 0, 1).
$

Thử bản tin $0111$ với *chính ma trận trên*. XOR các hàng 2, 3 và 4, được $1010100 xor 1100010 xor 1110001 = 1000111$. Nếu bit 4 đảo, syndrome là $011$, ứng với cột 4. Với cách sắp cột $3,2,4,1,5,6,7$ của ví dụ tiếp theo, hàng đầu trở thành $1110000$. Phải sắp lại các cột của $H$ theo cùng thứ tự, rồi đọc lại vị trí các bit dữ liệu.

Trong ví dụ mô phỏng, $G = [I_k thick bar.v thick A]$ giữ dữ liệu ở đầu, nên dùng $H = [A^T thick bar.v thick I_(n-k)]$. Bốn hàng của $A$ là $111, 110, 101, 011$. Với $m=0111$, phần kiểm tra là $110 xor 101 xor 011=000$, do đó $U=0111000$. Phép _mod_ sau khi nhân ma trận lấy dư từng phần tử khi chia cho 2. Phải tra vị trí lỗi theo đúng ma trận đang dùng.


#pagebreak(weak: true)
== 8a.5. Mã vòng và phép chia CRC <t8a-5>

*Mã vòng* (_cyclic code_) là mã khối tuyến tính mà mọi phép dịch vòng của một từ mã đều cho từ mã hợp lệ. Ví dụ dịch phải lần lượt cho $1101 -> 1110 -> 0111 -> 1011 -> 1101$. Có thể mã hóa và tính syndrome bằng thanh ghi dịch có hồi tiếp, thuận tiện cho khối dài. BCH và Reed–Solomon là hai họ mã vòng nêu trong bài. #src[8a · tr. 25–30]

Khi viết vectơ theo thứ tự hệ số tăng dần $(u_0,u_1,dots,u_(n-1))$, ta có
$ U(X) = u_0 + u_1 X + dots + u_(n-1) X^(n-1). $
Nhân $X$ làm các hệ số dịch một vị trí. Đưa hạng $u_(n-1) X^n$ về đầu bằng cách lấy dư cho $X^n + 1$. Trong $"GF"(2)$, $X^n$ khi ấy tương ứng với 1. Sau $i$ lần dịch,
$ U^((i))(X) = X^i U(X) mod (X^n+1). $

*Đa thức sinh* $g(X)$ là đa thức khác 0 duy nhất có hệ số bậc cao nhất bằng 1 và bậc nhỏ nhất trong mã vòng. Đặt $q=n-k$, ta có $deg g = q$. Đa thức kiểm tra $h(X)$ thỏa
$ g(X) h(X) = X^n + 1. $
Mọi đa thức từ mã viết duy nhất được dưới dạng $U(X)=m(X)g(X)$ với $deg m < k$ hoặc $m=0$. Với cách mã hóa bằng phép nhân này, hàng thứ $i$ của $G$ chứa hệ số của $X^(i-1)g(X)$, $i=1,dots,k$. Dữ liệu gốc chưa chắc nằm liền nhau trong từ mã.

*Muốn giữ nguyên bản tin*, dùng cách mã hóa hệ thống. Với CRC (_cyclic redundancy check_), bit bên trái ghi MSB ứng với bậc cao nhất. Lúc đó các bit kiểm tra nằm bên phải. Thứ tự hệ số phải được thống nhất trước khi bắt đầu.

*Bước 1.* Đếm bậc $q$ của $g(X)$ bằng số bit của đa thức sinh trừ 1. Nối đúng $q$ số 0 vào đuôi bản tin MSB trước, tương ứng với $X^q m(X)$.

*Bước 2.* Đặt bit 1 đầu của số chia thẳng cột với bit 1 đầu của phần còn lại rồi XOR. Bỏ qua những cột đã thành 0. Lặp tới khi phần còn lại có bậc nhỏ hơn $q$. Viết số dư $p(X)$ bằng đúng $q$ bit, kể cả các số 0 đầu.
$ X^q m(X) = Q(X)g(X) + p(X). $

*Bước 3.* Thay $q$ số 0 đã nối bằng $q$ bit dư. Do $p(X)+p(X)=0$ trong trường nhị phân, từ mã phải chia hết cho đa thức sinh.
$ U(X) = X^q m(X) + p(X) = Q(X)g(X). $

*Bước 4.* Bên thu chia thẳng $r(X)$ cho $g(X)$, *không nối thêm số 0*. Vì $r(X) = U(X) + e(X)$, ta có
$ S(X) = r(X) mod g(X) = e(X) mod g(X). $
Số dư khác 0 báo lỗi, cần loại khối hoặc yêu cầu phát lại trong hệ ARQ. Số dư bằng 0 cho phép nhận khối, kể cả trường hợp mẫu lỗi là bội khác 0 của $g(X)$. CRC ở các bài này chỉ phát hiện lỗi. #src[8a · tr. 30–36]

#pagebreak(weak: true)
=== Ví dụ (7, 4) · Đọc thứ tự hệ số và dựng hai ma trận <v8a-1>

Trang 31 trình bày $m=1011$ theo thứ tự *hệ số thấp trước*. Với $g(X) = 1 + X + X^3$, lấy $q=3$, đọc $m(X)=1+X^2+X^3$. Nhân rồi chia trong trường nhị phân được
$
  X^3 m(X) & = X^6 + X^5 + X^3 \
           & = (X^3+X^2+X+1)(X^3+X+1)+1.
$
Dư bằng 1, tức $100$ theo thứ tự đang dùng. Cộng lại để thu $U(X)=1+X^3+X^5+X^6$. Đọc từ bậc 0 lên được $100 thin 1011$. Nếu nhập MSB trước như trong mô phỏng, đảo cách đọc các hệ số, được bản tin $1101$, đa thức sinh $1011$ và từ mã $1101 thin 001$.

*Dựng ma trận.* Dịch hàng $1101000$ sang phải từng vị trí tạo $G_0$. Lấy hàng 3 XOR hàng 1, rồi lấy hàng 4 XOR cả hàng 1 và 2. Hai hàng mới là $1110010$ và $1010001$, nên bốn cột cuối tạo thành $I_4$.
$
  G_0 = mat(delim: "[", 1, 1, 0, 1, 0, 0, 0; 0, 1, 1, 0, 1, 0, 0; 0, 0, 1, 1, 0, 1, 0; 0, 0, 0, 1, 1, 0, 1),
  quad G = mat(delim: "[", augment: #3, 1, 1, 0, 1, 0, 0, 0; 0, 1, 1, 0, 1, 0, 0; 1, 1, 1, 0, 0, 1, 0; 1, 0, 1, 0, 0, 0, 1).
$
Lấy ba cột đầu của $G$ làm $P$. Ghép $I_3$ với $P^T$ để có
$
  H = mat(delim: "[", augment: #3, 1, 0, 0, 1, 0, 1, 1; 0, 1, 0, 1, 1, 1, 0; 0, 0, 1, 0, 1, 1, 1).
$
Thử lại $m=1011$, XOR các hàng 1, 3, 4 của $G$ cho $1101000 xor 1110010 xor 1010001 = 1001011$. Kết quả trùng với phép chia. #src[8a · tr. 31–34]

*Đọc đoạn mô phỏng CRC.* _Polynomial_ chọn các nhánh hồi tiếp, _InitialState_ là nội dung ban đầu của thanh ghi, _FinalXOR_ là dãy XOR với số dư trước khi nối vào dữ liệu. Ví dụ đặt hai dãy sau đều bằng $000$. Máy phát tạo từ mã bằng _generate_. Máy thu dùng _detect_ với cùng tham số. Nếu đảo bit đầu từ mã thì cờ lỗi bằng 1. Nếu giữ dòng đảo bit ở dạng chú thích, khối vẫn nguyên vẹn và cờ bằng 0. #src[8a · tr. 32–36]

#tab(
  [Các đa thức CRC trong slide 4G và 5G, ghi bằng số mũ có hệ số 1],
  (1fr, 1fr, 3.7fr),
  [Tên],
  [Hệ thống],
  [Các số mũ của $D$ từ cao xuống thấp],
  [CRC24A],
  [4G, 5G],
  [$24,23,18,17,14,11,10,7,6,5,4,3,1,0$],
  [CRC24B],
  [4G, 5G],
  [$24,23,6,5,1,0$],
  [CRC24C],
  [5G],
  [$24,23,21,20,17,15,13,12,8,4,2,1,0$],
  [CRC16],
  [4G, 5G],
  [$16,12,5,0$],
  [CRC11],
  [5G],
  [$11,10,9,5,0$],
  [CRC8],
  [4G],
  [$8,7,4,3,1,0$],
  [CRC6],
  [5G],
  [$6,5,0$],
)
CRC16 cho $g(D)=D^16+D^12+D^5+1$, tức 16 bit kiểm tra. #src[8a · tr. 37–38]

#pagebreak(weak: true)
== 8a.6. Bài tập CRC với thứ tự MSB trước <t8a-6>

=== Bài 8.2 · Chứng minh lỗi bị phát hiện <p8-2>

*(a) Mã hóa $M=10010011$ với $G=1001$.* Đa thức $g(X)=X^3+1$ dài 4 bit nhưng có bậc 3. Bản tin $m(X)=X^7+X^4+X+1$ được nối ba số 0 thành $10010011000$. Chữ số 1 cao nhất ở bậc 10 nên bước đầu dịch $g(X)$ thêm $10-3=7$ vị trí.

#tab(
  [Phép chia phía phát của Bài 8.2],
  (0.75fr, 1.35fr, 1.35fr, 1.35fr),
  [Bội của $g$],
  [Trước XOR],
  [Số chia đã dịch],
  [Sau XOR],
  [$X^7 g$],
  [$10010011000$],
  [$10010000000$],
  [$00000011000$],
  [$X g$],
  [$00000011000$],
  [$00000010010$],
  [$00000001010$],
  [$g$],
  [$00000001010$],
  [$00000001001$],
  [$00000000011$],
)

Ba bit dư là $011$, tức $p(X)=X+1$. Thay ba số 0 cuối bằng $011$, được $U=10010011011$.

*(b) Kiểm tra mẫu lỗi $e=00001010000$.* Đếm từ phải, hai bit 1 ứng với $X^6$ và $X^4$. Chia mẫu lỗi bằng cách khử hạng bậc cao nhất sau mỗi lần cộng.
$
  X^6+X^4 & -> X^4+X^3 quad "(cộng " X^3 g ")" \
          & -> X^3+X quad "(cộng " X g ")" \
          & -> X+1 quad "(cộng " g ")".
$

Để kiểm riêng ở máy thu, lập $r=10010011011 xor 00001010000 = 10011001011$. Các bước chia trực tiếp là
$
  10011001011 xor 10010000000 & = 00001001011, \
  00001001011 xor 00001001000 & = 00000000011.
$
#ans[$U=10010011011$. Cả hai cách đều cho $S=011 != 000$, nên bên thu phát hiện lỗi.]

*Cách nhận ra lỗi trong một phép nhẩm.* Với $g(X)=X^3+1$, chia $X^3$ cho $g$ được dư 1. Bởi $X^6=X^3 X^3$ và $X^4=X^3 X$, hai hạng cho dư lần lượt là 1 và $X$. Vì thế $e(X)$ cho dư $1+X=011$. Có thể kiểm tra kết quả này bằng cách nhìn khoảng cách hai bit sai. Chúng cách nhau hai vị trí nên sau phép chia, hai hạng còn dư không triệt tiêu nhau.

#key[Trong Base-N, BIN, nhập 10010011011, chọn xor rồi nhập 1010000 và nhấn =. Kết quả là 10011001011. XOR với 10010000000 cho 1001011. Lấy kết quả này XOR với 1001000 cho 11, tức số dư 011 khi ghi đủ ba bit.]

#pagebreak(weak: true)
=== Bài 8.3 · Khi CRC chấp nhận một từ sai <p8-3>

*(a) Phía phát.* Đọc $M=101110001$ theo MSB trước, suy ra $m(X)=X^8+X^6+X^5+X^4+1$. Dùng $g(X)=X^3+1$, nối $000$ sau bản tin. Mỗi dòng dưới đây là kết quả XOR với bội của $g$ ghi ở cột đầu.

*(b) Phía thu.* Dùng ngay $r=101110011000$. Hai phép chia đi chung bốn bước đầu nên có thể so sánh theo từng hàng.

#tab(
  [Bài 8.3. So sánh phép chia ở hai đầu đường truyền],
  (1.2fr, 1.5fr, 1.5fr, 1.5fr),
  [Thao tác],
  [Mặt nạ XOR],
  [Bên phát],
  [Bên thu],
  [Ban đầu],
  [—],
  [$101110001000$],
  [$101110011000$],
  [Cộng $X^8 g$],
  [$100100000000$],
  [$001010001000$],
  [$001010011000$],
  [Cộng $X^6 g$],
  [$001001000000$],
  [$000011001000$],
  [$000011011000$],
  [Cộng $X^4 g$],
  [$000010010000$],
  [$000001011000$],
  [$000001001000$],
  [Cộng $X^3 g$],
  [$000001001000$],
  [$000000010000$],
  [$000000000000$],
  [Cộng $X g$],
  [$000000010010$],
  [$000000000010$],
  [Đã dừng],
)

Bên phát thu được số dư $010$, nên $U=101110001010$. Bên thu tính $S=000$, chấp nhận từ và đọc ra chín bit đầu $101110011$. Tuy nhiên, hai bit đã thay đổi so với từ phát. Thật vậy,
$ e = r xor U = 000000010010, quad e(X) = X^4 + X = X g(X). $
#ans[CRC không phát hiện lỗi vì $e(X)$ chia hết cho $g(X)$. Nếu câu hỏi là “Does the CRC pass?”, chọn có. Nếu hỏi “Is the received data identical to the transmitted data?”, chọn không.]
#key[Kiểm tra nhanh trong Base-N, BIN. Nhập 101110011000, chọn xor, nhập 101110001010 rồi nhấn =. Đọc sáu bit cuối 010010, tức 1001 dịch trái một vị trí. Không dùng phép chia số nguyên để tìm dư CRC.]

#fig([So sánh từng cột trong Bài 8.3. Hai lỗi cách nhau ba vị trí])[
  #set text(11pt)
  #let vals = ("101110001010", "101110011000", "000000010010")
  #grid(
    columns: (24mm,) + (1fr,) * 12,
    inset: (x: 1pt, y: 4pt),
    align: center + horizon,
    stroke: (x, y) => if x > 0 and y > 0 {
      (
        left: if x == 10 { 1.4pt + blue } else { 0.5pt + linecolor },
        rest: 0.5pt + linecolor,
      )
    },
    fill: (x, y) => if (x == 8 or x == 11) and y > 0 { tint },
    [Bậc], ..range(12).map(i => str(11 - i)),
    ..vals
      .enumerate()
      .map(pair => {
        let (row, bits) = pair
        (
          (([Phát $U$], [Thu $r$], [Lỗi $e$]).at(row),)
            + range(12).map(i => {
              if i == 7 or i == 10 {
                text(weight: "bold", fill: blue, bits.at(i))
              } else { bits.at(i) }
            })
        )
      })
      .flatten(),
  )
]
Vạch đậm tách chín bit thông tin và ba bit CRC. Lỗi ở bậc 4 thay đổi một bit dữ liệu. Lỗi ở bậc 1 thay đổi một bit kiểm tra. Khi cùng xuất hiện, hai hạng $X^4$ và $X$ cho cùng số dư $X$ nên XOR triệt tiêu. Đó là lý do phải phân biệt kết luận từ phép kiểm tra ở máy thu với kết luận khi đã biết cả từ phát.


#let c8plot(x, y, body, w: 16, h: 6) = place(
  top + left,
  dx: (x - w / 2) * 1mm,
  dy: (y - h / 2) * 1mm,
  box(width: w * 1mm, height: h * 1mm)[#align(center + horizon)[#body]],
)
#let c8edge(
  x1,
  y1,
  x2,
  y2,
  dash: false,
  active: false,
  arrow: false,
  faint: false,
) = {
  let col = if active { blue } else if faint { luma(61%) } else { ink }
  let pen = (
    paint: col,
    thickness: if active { 1.9pt } else if faint { 0.65pt } else { 0.9pt },
    dash: if dash { "dashed" } else { none },
  )
  place(top + left, line(
    start: (x1 * 1mm, y1 * 1mm),
    end: (x2 * 1mm, y2 * 1mm),
    stroke: pen,
  ))
  if arrow {
    let k = calc.sqrt((x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1))
    let xx = (x2 - x1) / k
    let yy = (y2 - y1) / k
    place(top + left, polygon(
      fill: col,
      (x2 * 1mm, y2 * 1mm),
      ((x2 - 3 * xx + yy) * 1mm, (y2 - 3 * yy - xx) * 1mm),
      ((x2 - 3 * xx - yy) * 1mm, (y2 - 3 * yy + xx) * 1mm),
    ))
  }
}
#let c8graph() = block(width: 164mm, height: 58mm)[
  #set text(11pt)
  #c8edge(39, 25, 72, 9, dash: true, arrow: true)
  #c8edge(92, 9, 125, 25, dash: true, arrow: true)
  #c8edge(125, 33, 92, 49, arrow: true)
  #c8edge(72, 49, 39, 33, arrow: true)
  #c8edge(78, 12, 78, 46, arrow: true)
  #c8edge(86, 46, 86, 12, dash: true, arrow: true)
  #c8edge(19, 26, 6, 26)
  #c8edge(6, 26, 6, 32)
  #c8edge(6, 32, 19, 32, arrow: true)
  #c8edge(145, 26, 158, 26, dash: true)
  #c8edge(158, 26, 158, 32, dash: true)
  #c8edge(158, 32, 145, 32, dash: true, arrow: true)
  #for (x, y, name, bits) in (
    (29, 29, "a", "00"),
    (82, 7, "b", "10"),
    (82, 51, "c", "01"),
    (135, 29, "d", "11"),
  ) {
    c8plot(
      x,
      y,
      rect(
        width: 20mm,
        height: 10mm,
        radius: 5mm,
        stroke: 0.8pt + blue,
        fill: tint,
      )[#align(center + horizon)[*#name* · #bits]],
      w: 20,
      h: 10,
    )
  }
  #for (x, y, data) in (
    (11, 22, "0/00"),
    (153, 22, "1/10"),
    (52, 13, "1/11"),
    (112, 13, "1/01"),
    (52, 45, "0/11"),
    (112, 45, "0/01"),
    (71, 29, "0/10"),
    (93, 29, "1/00"),
  ) {
    c8plot(x, y, data, w: 12)
  }
]
#let c8trellis(states, bits, out, rx: none, pm: none, flush: false) = {
  let n = bits.len()
  let x(j) = 19 + 139 * j / n
  let y(i) = 19 + 10 * i
  let visible(j, i) = {
    if j == 0 { i == 0 } else if j == 1 { i < 2 } else if flush and j == n {
      i == 0
    } else if flush and j == n - 1 { i == 0 or i == 2 } else { true }
  }
  block(width: 164mm, height: if rx == none { 61mm } else { 68mm })[
    #set text(10.5pt)
    #for j in range(n) {
      for i in range(4) {
        if visible(j, i) {
          for u in (0, 1) {
            let dest = u + 2 * calc.rem(i, 2)
            if visible(j + 1, dest) and not (flush and j >= n - 2 and u == 1) {
              c8edge(x(j), y(i), x(j + 1), y(dest), dash: u == 1, faint: true)
            }
          }
        }
      }
    }
    #for j in range(n) {
      c8edge(
        x(j),
        y(states.at(j)),
        x(j + 1),
        y(states.at(j + 1)),
        dash: bits.at(j) == "1",
        active: true,
      )
    }
    #for j in range(n + 1) {
      for i in range(4) {
        if visible(j, i) {
          let onpath = states.at(j) == i
          if pm == none {
            let r = if onpath { 1.5mm } else { 0.85mm }
            place(top + left, dx: x(j) * 1mm - r, dy: y(i) * 1mm - r, circle(
              radius: r,
              fill: if onpath { blue } else { luma(49%) },
            ))
          } else {
            c8plot(
              x(j),
              y(i),
              circle(
                radius: 3mm,
                stroke: 0.65pt + if onpath { blue } else { luma(50%) },
                fill: if onpath { blue } else { white },
                inset: 0pt,
              )[#align(center + horizon)[#text(
                fill: if onpath { white } else { ink },
                str(pm.at(j).at(i)),
              )]],
              w: 6,
              h: 6,
            )
          }
        }
      }
      c8plot(x(j), 4, str(j), w: 11)
      if j < n {
        let mid = (x(j) + x(j + 1)) / 2
        c8plot(mid, 10, strong(bits.at(j)), w: 12)
        c8plot(mid, 57, strong(out.at(j)), w: 12)
        if rx != none { c8plot(mid, 64, rx.at(j), w: 12) }
      }
    }
    #for (i, s) in ("a · 00", "b · 10", "c · 01", "d · 11").enumerate() {
      c8plot(7, y(i), s, w: 14)
    }
    #c8plot(7, 4, [$j$])
    #c8plot(7, 10, [Vào])
    #c8plot(7, 57, [Ra])
    #if rx != none { c8plot(7, 64, [Thu]) }
  ]
}

= 8b · Mã chập <l8b>

== 8b.1. Thanh ghi dịch và đa thức sinh <t8b-1>

Bộ mã khối chờ đủ $k$ bit trước khi tạo một từ mã. Khi dữ liệu đến nối tiếp, *bộ mã chập* (_convolutional encoder_) làm việc theo từng nhịp. Đầu ra phụ thuộc cả đầu vào hiện tại lẫn các bit đã lưu. Vì thế, cùng một bit vào có thể cho hai cặp ra khác nhau nếu trạng thái ban đầu khác nhau. #src[8b · tr. 4–9]

Ký hiệu $(n,k,M)$ cho biết mỗi nhịp nhận $k$ bit, sinh $n$ bit qua $n$ bộ cộng modulo 2 và dùng $M$ tầng trễ cho mỗi ngõ vào trong các ví dụ của bài giảng. *Chiều dài ràng buộc* (_constraint length_) $K=M+1$ đếm số nhịp mà một bit có thể ảnh hưởng đến đầu ra, kể cả nhịp nó đi vào. Phân biệt $M$ ở đây với số điểm trên chòm sao điều chế.

Với một ngõ vào, trạng thái đầu toàn 0 và $L$ bit thông tin, nối $M$ bit 0 để kết thúc ở trạng thái toàn 0 (_zero termination_). Bộ mã chạy $L+M$ nhịp. Tổng số bit ra $N$ và tỉ lệ mã hữu ích $r$ là
$ N=n(L+M), quad r=L/(n(L+M)), quad r approx 1/n quad "khi" L gt.double M. $
Tỉ lệ danh định bằng $k/n$. Khi đề yêu cầu tính độ dài một khối ngắn, cần đếm cả đuôi nếu dùng quy ước kết thúc trên. Với mã $(2,1,2)$, có hai ngõ ra, một ngõ vào, hai phần tử nhớ và $K=3$.

#fig(
  [Bộ mã chập (7, 5). Mỗi ô D trễ một nhịp, mỗi nút có dấu cộng thực hiện XOR],
)[
  #set text(11pt)
  #block(width: 164mm, height: 58mm)[
    #c8plot(8, 29, [Vào])
    #c8edge(16, 29, 36, 29, arrow: true)
    #c8edge(49, 29, 80, 29, arrow: true)
    #c8edge(93, 29, 105, 29)
    #for (x, s) in ((24, [$u$]), (64, [$s_1$]), (105, [$s_2$])) {
      place(top + left, dx: x * 1mm - 1.05mm, dy: 27.95mm, circle(
        radius: 1.05mm,
        fill: ink,
      ))
      c8plot(if x == 24 { 19 } else { x + 7 }, 25, s, w: 10)
    }
    #c8edge(24, 29, 59, 13, arrow: true)
    #c8edge(64, 29, 64, 16, arrow: true)
    #c8edge(105, 29, 69, 13, arrow: true)
    #c8edge(24, 29, 59, 45, arrow: true)
    #c8edge(105, 29, 69, 45, arrow: true)
    #for x in (42.5, 86.5) {
      c8plot(
        x,
        29,
        rect(
          width: 13mm,
          height: 10mm,
          fill: tint,
          stroke: 0.7pt + blue,
        )[#align(center + horizon)[$D$]],
        w: 13,
        h: 10,
      )
    }
    #for (y, t, h) in ((11, [$c^((1))$], 3), (47, [$c^((2))$], 55)) {
      c8plot(
        64,
        y,
        circle(
          radius: 5mm,
          stroke: 0.8pt + blue,
          fill: tint,
          inset: 0pt,
        )[#align(center + horizon)[#text(15pt)[+]]],
        w: 10,
        h: 10,
      )
      c8edge(68, y + 0.375 * (h - y), 78, h)
      c8edge(78, h, 145, h, arrow: true)
      c8plot(154, h, t)
    }
  ]
]

*Đọc nhánh nối.* Gọi $u$ là bit mới, $s_1$ là bit vừa vào ở nhịp trước, $s_2$ là bit vào trước đó hai nhịp. Nhánh 1 cộng cả ba bit, nhánh 2 bỏ qua $s_1$. Tính hai đầu ra *trước khi* dịch bộ nhớ.
$
  c^((1)) = u xor s_1 xor s_2, quad c^((2)) = u xor s_2, quad (s'_1,s'_2) = (u,s_1).
$

#pagebreak(weak: true)
== 8b.2. Sơ đồ trạng thái và lưới thời gian <t8b-2>

Đặt $D$ là phép trễ một nhịp. Hệ số 1 của $D^j$ nghĩa là lấy tín hiệu đã trễ $j$ nhịp đưa đến bộ cộng. Một đường nối có đáp ứng xung (_impulse response_) với hệ số $(g_M^((i)),dots,g_0^((i)))$ và đa thức sinh
$ g^((i))(D)=g_M^((i))D^M + dots + g_1^((i))D + g_0^((i)). $
Trong ví dụ này, hai chuỗi hệ số viết ở hệ bát phân là $(7,5)_8$. Ta có $7_8=111_2$ và $5_8=101_2$, nên
$ g^((1))(D)=D^2+D+1, quad g^((2))(D)=D^2+1. $

Đây là bộ mã không hệ thống (_nonsystematic_). Đầu ra gồm hai dãy đã biến đổi. Chữ $D$ biểu diễn độ trễ, còn $X$ trong phép chia CRC biểu diễn biến của đa thức từ mã. Mã hóa chập dùng phép nhân và cộng modulo 2, không chia lấy dư như CRC.

#fig([Sơ đồ trạng thái. Nét liền ứng với đầu vào 0, nét đứt ứng với đầu vào 1])[
  #c8graph()
]

Trên sơ đồ trạng thái (_state diagram_), nhãn trước dấu gạch chéo là bit vào, nhãn sau là cặp ra theo thứ tự nhánh 1, nhánh 2. Mỗi nút có hai nhánh vào và hai nhánh ra. Chẳng hạn, tại $b=10$ với $u=0$, ta có $c^((1))=0 xor 1 xor 0=1$, $c^((2))=0 xor 0=0$ và trạng thái kế là $01$, tức $c$. #src[8b · tr. 18–22]

#tab(
  [Bảng chuyển trạng thái. Mỗi ô ghi trạng thái kế và cặp bit phát],
  (1.4fr, 1fr, 1.65fr, 1.65fr),
  [Trạng thái],
  [$s_1 s_2$],
  [Vào 0],
  [Vào 1],
  [$a$],
  [$00$],
  [$a$ phát $00$],
  [$b$ phát $11$],
  [$b$],
  [$10$],
  [$c$ phát $10$],
  [$d$ phát $01$],
  [$c$],
  [$01$],
  [$a$ phát $11$],
  [$b$ phát $00$],
  [$d$],
  [$11$],
  [$c$ phát $01$],
  [$d$ phát $10$],
)

#key[Kiểm tra cách đổi đa thức trong Base-N. Chọn OCT, nhập 7, nhấn = rồi chọn BIN để đọc 111. Chuyển về OCT rồi làm tương tự với 5 để đọc 101. Viết đủ ba hệ số theo thứ tự $D^2,D,1$.]

#pagebreak(weak: true)
== 8b.3. Hai ví dụ mã hóa trong bài giảng <t8b-3>

*Lưới thời gian* (_trellis_) trải sơ đồ trạng thái theo từng nhịp. Tính cả cột khởi tạo $j=0$, có $L+K$ cột, đánh số đến $L+K-1$. Với mã $(2,1,2)$, từ $a$ chỉ đến được $a$ hoặc $b$ sau nhịp đầu. Từ $j=K-1$ đến $j=L$, cả bốn trạng thái đều có thể đạt tới. Khi ép đuôi 00, cột áp cuối chỉ còn $a,c$ và cột cuối chỉ còn $a$. #src[8b · tr. 10–14, 18–23]

*Ví dụ 1. Một ngõ vào, hai ngõ ra.* Bản tin $11001$ được viết theo lũy thừa giảm dần là $m(D)=D^4+D^3+1$. Nhân với từng đa thức, bỏ từng cặp hạng giống nhau vì $D^j + D^j=0$ trong trường nhị phân.
$
  c^((1))(D) & = (D^4+D^3+1)(D^2+D+1) \
             & = (D^6+D^5+D^4)+(D^5+D^4+D^3)+(D^2+D+1) \
             & = D^6+D^3+D^2+D+1, \
  c^((2))(D) & = (D^4+D^3+1)(D^2+1) \
             & = D^6+D^5+D^4+D^3+D^2+1.
$

Viết đủ bảy hệ số cho mỗi nhánh, lần lượt được $1001111$ và $1111101$. Ghép hai bit cùng cột cho $11,01,01,11,11,10,11$. Kiểm bằng bảng trạng thái với đầu vào $11001 thin 00$, đường đi là $a -> b -> d -> c -> a -> b -> c -> a$. Tổng cộng $2(5+2)=14$ bit. Đuôi 00 đã được tính trong hai hệ số cuối của tích, không nhân thêm $D^2$.

#tab(
  [Cách trượt cửa sổ ba bit, tương ứng hai dãy 111 và 101],
  (2.3fr,) + (1fr,) * 7,
  [Nhịp],
  [1],
  [2],
  [3],
  [4],
  [5],
  [6],
  [7],
  [$u thin s_1 thin s_2$],
  [100],
  [110],
  [011],
  [001],
  [100],
  [010],
  [001],
  [Nhánh 1],
  [1],
  [0],
  [0],
  [1],
  [1],
  [1],
  [1],
  [Nhánh 2],
  [1],
  [1],
  [1],
  [1],
  [1],
  [0],
  [1],
)

*Ví dụ 2. Hai ngõ vào, ba ngõ ra.* Mã $(3,2,1)$ có $K=2$ cho mỗi ngõ vào. Đặt $m_1=101$ và $m_2=011$, tương ứng $m_1(D)=D^2+1$ và $m_2(D)=D+1$. Mỗi đầu ra cộng đóng góp từ hai ngõ vào. Đọc các cặp đa thức nối từ ngõ 1 và 2 đến từng bộ cộng lần lượt là $(D+1,1)$, $(1,D)$ và $(D+1,D)$. #src[8b · tr. 8, 15–17]
$
  c^((1)) & = (D^2+1)(D+1)+(D+1) = D^3+D^2 && -> 1100, \
  c^((2)) & = (D^2+1)+(D+1)D = D+1         && -> 0011, \
  c^((3)) & = (D^2+1)(D+1)+(D+1)D = D^3+1  && -> 1001.
$

Lấy lần lượt từng cột của ba dãy theo thứ tự ngõ ra 1, 2, 3. Cột đầu là $1,0,1$, cột hai là $1,0,0$, cột ba là $0,1,0$ và cột cuối là $0,1,1$. Dãy truyền gồm $101,100,010,011$, ứng với bốn nhịp, trong đó một nhịp dùng để xóa bộ nhớ.

#pagebreak(weak: true)
== 8b.4. Mã hóa bằng ba cách <t8b-4>

=== Bài 8.4 · Bản tin 10101110, bộ mã (2, 1, 2) <p8-4>

*Cách 1. Nhân đa thức.* Đọc $m(D)=D^7+D^5+D^3+D^2+D$. Để tránh bỏ sót hạng khi khai triển, viết thành ba hàng $D^2 m$, $D m$ và $m$, căn theo lũy thừa $D^9$ đến $D^0$. Viết cả số 0 cuối vì bit dữ liệu cuối là 0.

#tab(
  [Cộng theo cột trong trường nhị phân. Hai dòng cuối là hai ngõ ra],
  (2.6fr,) + (1fr,) * 10,
  [Đa thức],
  [$D^9$],
  [$D^8$],
  [$D^7$],
  [$D^6$],
  [$D^5$],
  [$D^4$],
  [$D^3$],
  [$D^2$],
  [$D$],
  [$1$],
  [$D^2 m$],
  [1],
  [0],
  [1],
  [0],
  [1],
  [1],
  [1],
  [0],
  [0],
  [0],
  [$D m$],
  [0],
  [1],
  [0],
  [1],
  [0],
  [1],
  [1],
  [1],
  [0],
  [0],
  [$m$],
  [0],
  [0],
  [1],
  [0],
  [1],
  [0],
  [1],
  [1],
  [1],
  [0],
  [$c^((1))$],
  [1],
  [1],
  [0],
  [1],
  [0],
  [0],
  [1],
  [0],
  [1],
  [0],
  [$c^((2))$],
  [1],
  [0],
  [0],
  [0],
  [0],
  [1],
  [0],
  [1],
  [1],
  [0],
)

Nhánh 1 XOR cả ba hàng, nhánh 2 chỉ XOR hàng đầu với hàng thứ ba. Chẳng hạn, cột $D^4$ lần lượt cho $1 xor 1 xor 0=0$ và $1 xor 0=1$.
$
  c^((1)) & = D^2 m+D m+m = D^9+D^8+D^6+D^3+D, \
  c^((2)) & = D^2 m+m = D^9+D^4+D^2+D.
$
Vậy hai ngõ ra là $1101001010$ và $1000010110$. Ghép cột đầu được $11$, cột thứ hai được $10$, tiếp tục tới cột cuối $00$.

*Cách 2. Lần theo sơ đồ trạng thái.* Khởi đầu $a=00$, đọc từng bit từ trái sang phải. Nối hai số 0 sau *đủ tám bit* thông tin. Nhịp 1 đưa $a$ sang $b$ và phát $11$. Nhịp 2 đưa $b$ sang $c$ và phát $10$. Nhịp 3, từ $c=01$ với $u=1$, ta có $1 xor 0 xor 1 = 0$, $1 xor 1 = 0$, phát $00$ và về $b$. Lặp lại hai phép XOR rồi cập nhật trạng thái ở mỗi nhịp.

#tab(
  [Tra nhánh theo thời gian. Cột 9, 10 dành cho hai bit đuôi],
  (2.5fr,) + (1fr,) * 10,
  [Nhịp],
  [1],
  [2],
  [3],
  [4],
  [5],
  [6],
  [7],
  [8],
  [9],
  [10],
  [Trước],
  [$a$],
  [$b$],
  [$c$],
  [$b$],
  [$c$],
  [$b$],
  [$d$],
  [$d$],
  [$c$],
  [$a$],
  [Bit vào],
  [1],
  [0],
  [1],
  [0],
  [1],
  [1],
  [1],
  [0],
  [0],
  [0],
  [Cặp ra],
  [11],
  [10],
  [00],
  [10],
  [00],
  [01],
  [10],
  [01],
  [11],
  [00],
  [Sau],
  [$b$],
  [$c$],
  [$b$],
  [$c$],
  [$b$],
  [$d$],
  [$d$],
  [$c$],
  [$a$],
  [$a$],
)

*Cách 3. Vẽ trellis.* Đặt bốn hàng $a,b,c,d$, vẽ $8+3=11$ cột từ 0 đến 10. Nối các trạng thái theo bảng chuyển, mỗi nhịp chọn đúng một nhánh khớp bit vào. Đánh dấu đường đi và chép nhãn ra từ trái sang phải.

#fig([Đường mã hóa của Bài 8.4. Hai nhịp cuối đưa bộ nhớ về trạng thái a])[
  #c8trellis(
    (0, 1, 2, 1, 2, 1, 3, 3, 2, 0, 0),
    "1010111000",
    ("11", "10", "00", "10", "00", "01", "10", "01", "11", "00"),
    flush: true,
  )
]

Ở nhịp 8, bit thông tin 0 đưa máy từ $d$ sang $c$. Nhịp 9 đã về $a$ nhưng vẫn còn nhịp 10 để đủ hai bit đuôi theo quy ước. Khi đó $0$ đưa $a$ về chính nó và phát $00$. Đây là lý do không được bỏ cặp $00$ cuối chỉ vì bộ nhớ đã bằng 0.

#ans[Theo cách kết thúc của Bài 8b, $U=(11,10,00,10,00,01,10,01,11,00)$ dài $2(8+2)=20$ bit, tỉ lệ hữu ích $8/20=0.4$. Nếu đề ghi _without termination_ thì lấy tám cặp đầu, tổng cộng 16 bit.]

#key[Trong Base-N, BIN, XOR 1010111000 với 101011100. Tiếp tục XOR kết quả với 10101110 để lấy 1101001010. Tính riêng 1010111000 XOR 10101110 được 1000010110. Ghi đủ mười cột rồi ghép hai hàng theo từng cột.]


== 8b.5. Giải mã hợp lý cực đại trên kênh nhị phân <t8b-5>

Giải mã sai khi $hat(m) != m$. Để giảm xác suất sai với các bản tin đồng khả năng, quy tắc _maximum likelihood_ (ML) chọn $hat(c)$ làm xác suất nhận $r$ lớn nhất rồi đọc các bit vào để suy ra $hat(m)$. Với kênh nhị phân đối xứng không nhớ (_binary symmetric channel_, BSC), mỗi bit lật với xác suất $p$ và giữ nguyên với xác suất $1-p$, độc lập với các bit khác. #src[8b · tr. 24–26]

Nếu $r$ và $c$ dài $N$ bit, khác nhau tại $d$ vị trí, có $d$ thừa số $p$ và $N-d$ thừa số $1-p$. Nhân các xác suất có điều kiện, rồi lấy log để chuyển tích thành tổng.
$
      p(r | c) & = product_(i=1)^N p(r_i | c_i) = p^d (1-p)^(N-d), \
  log p(r | c) & = d log p + (N-d) log(1-p) \
               & = d log (p/(1-p)) + N log(1-p).
$

Khi $0<p<1/2$, hệ số của $d$ âm, còn hạng cuối không đổi giữa các đường. Vì vậy chọn đường có log xác suất lớn nhất tương đương chọn đường có *khoảng cách Hamming nhỏ nhất*. Nếu $p=1/2$, các dãy cho cùng xác suất nhận $r$.

#pagebreak(weak: true)
== 8b.6. Thuật toán Viterbi và cách đọc đường sống sót <t8b-6>

*1. Tính chi phí nhánh* (_branch metric_, BM). So cặp bit nhận ở nhịp $j$ với cặp đầu ra ghi trên từng nhánh hợp lệ. Mỗi vị trí khác nhau cộng 1. Một cặp có BM bằng 0, 1 hoặc 2. #src[8b · tr. 27–29]

*2. Cộng dồn* (_path metric_, PM). Khởi tạo trạng thái $a$ có PM bằng 0, các trạng thái chưa tới được nhận giá trị vô cùng. Với mỗi nhánh đi vào nút đích, cộng BM của nhánh vào PM của nút xuất phát ở cột trước.

*3. So sánh và giữ đường* (_survivor_). Chỉ so các ứng viên cùng kết thúc ở một nút. Giữ PM nhỏ nhất và ghi lại nút trước cùng bit vào đã chọn. Từ cùng trạng thái, mọi nhánh tương lai có thể đi đều giống nhau, nên đường có tổng chi phí lớn hơn không thể vượt lên. Nếu hòa, lưu một đường theo quy ước và đánh dấu chỗ hòa. Có nhiều nhất $2^(K-1)=4$ đường được giữ ở mỗi cột của mã này.

*4. Truy vết* (_traceback_). Nếu biết đuôi 00, bắt đầu từ $a$ ở cột cuối. Nếu chưa biết trạng thái cuối, lấy nút có PM nhỏ nhất của cột đó. Lần theo các nút đã ghi về $j=0$, đảo lại thứ tự để đọc bit vào. Chỉ tách bit đuôi khi biết cách kết thúc.

#fig([Ví dụ giải mã trong bài giảng. Hai cặp ở nhịp 2 và 5 khác cặp đã phát])[
  #c8trellis(
    (0, 1, 3, 2, 0, 1, 2, 0),
    "1100100",
    ("11", "01", "01", "11", "11", "10", "11"),
    rx: ("11", "00", "01", "11", "10", "10", "11"),
    pm: (
      (0,),
      (2, 0),
      (2, 4, 1, 1),
      (2, 2, 1, 3),
      (1, 2, 3, 3),
      (2, 2, 2, 3),
      (3, 0, 2, 0),
      (2,),
    ),
    flush: true,
  )
]

Dãy thu $r=(11,00,01,11,10,10,11)$ cho hai ứng viên ở nhịp đầu, $a$ có PM bằng 2 và $b$ có PM bằng 0. Nhịp hai, từ $b$ phát $10$ hoặc $01$ đều khác $00$ một bit, nên $c,d$ cùng nhận PM bằng 1. Tại nhịp ba, muốn đến $c$ có thể đi từ $b$ với $4+2=6$ hoặc từ $d$ với $1+0=1$. Giữ $d$ làm nút trước.

Cột cuối cho $min(3+2, 2+0)=2$. Truy ngược theo các nút đậm, đọc xuôi $1100100$. Bỏ đuôi 00, thu lại $11001$. Các cặp thứ 2 và 5 mỗi cặp sai một bit, khớp PM cuối bằng 2.

#pagebreak(weak: true)
=== Bài 8.5 · Giải mã bốn cặp 00, 11, 11, 11 <p8-5>

*Bước 1. Lập bảng BM.* Giữ thứ tự trạng thái $a=00$, $b=10$, $c=01$, $d=11$ và thứ tự ngõ ra $(7,5)_8$. Ví dụ từ $b$ với bit 0 phát $10$. Cặp này khác $11$ đúng một vị trí nên nhánh có BM bằng 1 khi thu $11$.

#tab(
  [Tám nhánh của bộ mã và chi phí với hai cặp thu trong đề],
  (1fr, 1fr, 1fr, 1fr, 1.7fr, 1.7fr),
  [Từ],
  [Bit vào],
  [Đến],
  [Cặp ra],
  [BM khi thu 00],
  [BM khi thu 11],
  [$a$],
  [0],
  [$a$],
  [00],
  [0],
  [2],
  [$a$],
  [1],
  [$b$],
  [11],
  [2],
  [0],
  [$b$],
  [0],
  [$c$],
  [10],
  [1],
  [1],
  [$b$],
  [1],
  [$d$],
  [01],
  [1],
  [1],
  [$c$],
  [0],
  [$a$],
  [11],
  [2],
  [0],
  [$c$],
  [1],
  [$b$],
  [00],
  [0],
  [2],
  [$d$],
  [0],
  [$c$],
  [01],
  [1],
  [1],
  [$d$],
  [1],
  [$d$],
  [10],
  [1],
  [1],
)

*Bước 2. Cộng PM theo từng nút.* Chỉ có $a$ ở cột 0. Sau cặp $00$, đường $a -> a$ tốn 0 còn $a -> b$ tốn 2. Khi thu tiếp $11$, từ $a$ đến $a,b$ tốn thêm 2, 0 và từ $b$ đến $c,d$ đều tốn thêm 1. Vì vậy PM theo thứ tự $a,b,c,d$ lần lượt là $(2,0,3,3)$ ở cột 2.

#tab(
  [Từng phép cộng PM và BM. Hai ứng viên được xếp theo thứ tự cột đầu],
  (1.3fr, 1fr, 1fr, 1.7fr, 1.7fr),
  [Đích (từ)],
  [Nhịp 1],
  [Nhịp 2],
  [Nhịp 3],
  [Nhịp 4],
  [$a$ ($a,c$)],
  [$0+0$],
  [$0+2$],
  [$min(2+2, 3+0)$],
  [$min(3+2, 1+0)$],
  [$b$ ($a,c$)],
  [$0+2$],
  [$0+0$],
  [$min(2+0, 3+2)$],
  [$min(3+0, 1+2)$],
  [$c$ ($b,d$)],
  [—],
  [$2+1$],
  [$min(0+1, 3+1)$],
  [$min(2+1, 1+1)$],
  [$d$ ($b,d$)],
  [—],
  [$2+1$],
  [$min(0+1, 3+1)$],
  [$min(2+1, 1+1)$],
)

*Bước 3. Chọn đường sống sót.* Ở nhịp 3, PM là $(3,2,1,1)$, các nút trước tương ứng là $c,a,b,b$. Ở nhịp 4, PM là $(1,3,2,2)$, các nút trước là $c$, $a$ hoặc $c$, $d$, $d$. Hai đường đến $b$ cùng chi phí 3, nhưng không đường nào đi đến nút có PM nhỏ nhất. Nút cuối $a$ có PM bằng 1 ngay cả khi không ràng buộc trạng thái kết thúc.

*Bước 4. Truy vết.* Từ $a_4$ lùi qua $c_3$, $b_2$, $a_1$ đến $a_0$. Theo chiều phát, đường đi là $a -> a -> b -> c -> a$. Đọc bit vào lần lượt được $0,1,0,0$.

#fig(
  [Bài 8.5. Số trong nút là PM. Đường đậm đi qua các nút được chọn khi truy vết],
)[
  #c8trellis(
    (0, 0, 1, 2, 0),
    "0100",
    ("00", "11", "10", "11"),
    rx: ("00", "11", "11", "11"),
    pm: ((0,), (0, 2), (2, 0, 3, 3), (3, 2, 1, 1), (1, 3, 2, 2)),
  )
]

So lại bốn cặp phát trên đường vừa chọn với bốn cặp thu bằng khoảng cách Hamming.
$
       hat(c) & = (00,11,10,11), quad r=(00,11,11,11), \
  d(r,hat(c)) & = 0+0+1+0=1.
$

#ans[Dãy vào được giải mã là $0100$. Theo quy ước kết thúc bằng hai số 0 của Bài 8b, bản tin hữu ích là $01$. Nếu đề yêu cầu toàn bộ chuỗi vào hoặc không có bit đuôi, giữ đủ $0100$. Sai khác duy nhất nằm ở bit thứ hai của cặp thứ ba.]

#key[Kiểm tra PM của đường vừa chọn trong Base-N, BIN. Nhập 111111, chọn xor, nhập 111011 rồi nhấn =. Viết kết quả đủ tám bit thành 00000100. Đếm bit 1 được PM bằng 1. Giá trị thập phân 4 của mẫu lỗi không phải khoảng cách Hamming.]

=== Đọc mô phỏng mã chập và giải mã quyết định cứng <v8b-1>

Trong ví dụ mô phỏng, _poly2trellis_ nhận chiều dài ràng buộc $K=3$ cùng hai đa thức sinh bát phân $7,5$. Lệnh _convenc_ đưa $1100100$ qua lưới, tức bản tin $11001$ đã có sẵn hai số 0 cuối. Độ dài truy vết _tbl_ là 7. Bộ giải mã _vitdec_ dùng _hard_ để so bit nhị phân bằng khoảng cách Hamming, còn _trunc_ chọn điểm kết thúc theo PM của đoạn đang xét. #src[8b · tr. 23, 30]

Phân biệt hai mẫu lỗi trên hai trang cuối. Hình trellis ở trang 29 thay đổi các bit 4 và 10. Đoạn mô phỏng ở trang 30 đặt bit 3 và 5 của vectơ lỗi bằng 1. XOR từ phát với mẫu lỗi thứ hai làm cặp 2 và 3 cùng đổi từ $01$ sang $11$, do đó
$ r_"mô phỏng" = (11,11,11,11,11,10,11). $
Cộng dồn như trên cho PM ở bốn trạng thái cuối bằng $(2,3,3,3)$. Nút $a$ nhỏ nhất, truy ngược được $1100100$. Hai ví dụ có cùng số bit sai và cùng kết quả giải mã, dù các cặp nhận không giống nhau.


#pagebreak(weak: true)
== 8b.7. Hai hệ thống ghép mã kênh với QPSK <t8b-7>

=== Bài 8.6 · Từ CRC đến quyết định ở đầu thu <p8-6>

Nguồn phát $M=10110$ theo MSB trước với tốc độ $100$ kbit/s. Bộ phát thêm CRC với $G=1001$ rồi điều chế QPSK. Sau kênh truyền, bộ giải điều chế quyết định từng cặp bit. Bộ kiểm tra CRC mới quyết định có giao dữ liệu cho đích (_sink_) hay không.

#fig([Đơn vị dữ liệu ở từng khối của hệ CRC–QPSK trong Bài 8.6])[
  #set text(10.5pt)
  #let step(title, desc) = block(
    width: 100%,
    inset: (x: 2pt, y: 5pt),
    fill: tint,
    stroke: 0.5pt + blue,
  )[
    #align(center)[*#title* \ #desc]
  ]
  #grid(
    columns: (1fr, 14pt, 1fr, 14pt, 1.1fr, 14pt, 1.2fr, 14pt, 1.1fr),
    align: center + horizon,
    step([Nguồn], [5 bit]),
    [$->$],
    step([Thêm CRC], [8 bit]),
    [$->$],
    step([Điều chế], [4 ký hiệu]),
    [$->$],
    step([Giải điều chế], [4 cặp bit]),
    [$->$],
    step([Kiểm CRC], [3 bit dư]),
  )
]

*(a) Từ mã.* Đa thức $g(X)=X^3+1$ có bậc 3, nên nối $000$ vào $10110$. Chia theo hai bước XOR
$
  10110000 xor 10010000 & = 00100000, \
  00100000 xor 00100100 & = 00000100.
$
Dư $100$, suy ra $U=10110100$. Chia thành các cặp phát $10,11,01,00$.

*(b) Tốc độ sau mã hóa.* Mỗi khối chứa 5 bit nguồn, tương ứng $100/5=20$ nghìn khối/s. Mỗi khối phát $5+3=8$ bit. Vì thế $R_c=5/8$ và $R_b=20 times 8=160$ kbit/s.

*(c) Băng thông.* QPSK mang $log_2 4=2$ bit/ký hiệu nên $R_s=160/2=80$ kBd. Với hệ số roll-off $r=0.2$, băng thông thông dải $B=(1+0.2) times 80=96$ kHz. #src[6 · tr. 20, 22–24]

*(d) Dữ liệu ở đích.* Đọc đúng nhãn hình của đề. Tọa độ $I$ dương cho bit đầu bằng 1, âm cho 0. Tọa độ $Q$ dương cho bit sau bằng 1, âm cho 0. Hai trục là các biên quyết định.

#tab(
  [Giải điều chế theo dấu của phần thực và phần ảo],
  (1fr, 2fr, 1fr, 1fr, 1.3fr, 1.3fr),
  [Nhịp],
  [Mẫu $I+i Q$],
  [Dấu $I$],
  [Dấu $Q$],
  [Cặp thu],
  [Cặp phát],
  [1],
  [$0.2+0.2i$],
  [$+$],
  [$+$],
  [11],
  [10],
  [2],
  [$0.3-0.4i$],
  [$+$],
  [$-$],
  [10],
  [11],
  [3],
  [$-1.2-i$],
  [$-$],
  [$-$],
  [00],
  [01],
  [4],
  [$-0.2+2i$],
  [$-$],
  [$+$],
  [01],
  [00],
)

Ghép thành $r=11100001$. Chia trực tiếp cho $1001$ bằng cách lần lượt XOR với $10010000$, $01001000$, $00100100$, $00010010$ và $00001001$. Các giá trị sau mỗi lần XOR là
$ 01110001 -> 00111001 -> 00011101 -> 00001111 -> 00000110. $

#ans[$U=10110100$, $R_b=160$ kbit/s, $B=96$ kHz. Syndrome $110 != 000$, nên loại khối. Dãy $11100$ chỉ là năm bit đầu thu được trước khi kiểm tra. Không giao dãy này cho đích. Nếu có ARQ, gửi NACK.]

#key[Trong Calculate, nhập $100 times 8 div 5$ rồi = để có 160. Bấm $"Ans" div 2$ rồi = để có 80, tiếp theo $"Ans" times 1.2$ rồi = để có 96. Vì tốc độ ban đầu theo kbit/s nên kết quả cuối tính bằng kHz.]

#pagebreak(weak: true)
=== Bài 8.7 · ADC 8 bit, mã khối (6, 3) và QPSK <p8-7>

*(a) Số hóa và ghép khối.* ADC lấy mẫu $f_s=1$ kHz. Dải tham chiếu $0$ đến $5$ V là đơn cực nên dùng đủ 8 bit cho chỉ số mức không dấu. Với điện áp vào $1$ V, số mức và kích thước một bước là
$ L = 2^8=256, quad V_"LSB" = (5-0)/256 = 0.01953125 thin "V". $
Điện áp vào cách mốc 0 V một số bước bằng $(1-0)/0.01953125=51.2$. Lấy chỉ số nguyên 51. Vì $51=32+16+2+1$, từ mã tám bit là $00110011$. Điểm khác ví dụ lưỡng cực ở Bài 4 là không dành riêng bit dấu. #src[4 · tr. 13, 16–19]

Tốc độ ngay sau ADC bằng $R_"ADC"=8 times 1000=8000$ bit/s. Mỗi mẫu có tám bit mà bộ mã nhận từng nhóm ba bit. Theo yêu cầu _appending zeros_, thêm một bit 0 cuối mỗi mẫu rồi nhóm theo MSB trước.
$ 00110011 thin 0 = 001 thick bar.v thick 100 thick bar.v thick 110. $

*(b) Mã hóa.* Dùng ba hàng $V_1=110100$, $V_2=011010$, $V_3=101001$ của ma trận ở Bài 8.1. Khối $001$ chọn $V_3$, khối $100$ chọn $V_1$, còn khối $110$ chọn $V_1 xor V_2=110100 xor 011010=101110$.
$ U = 101001 thick bar.v thick 110100 thick bar.v thick 101110. $

*(c) Các ký hiệu phát.* Đọc theo từng cặp bit. Hình trong đề và các trang 20, 24 của Bài 6 cùng gán $11$ cho $45 degree$, $01$ cho $135 degree$, $00$ cho $-135 degree$, $10$ cho $-45 degree$. Hình dạng sóng ở trang 21 có cách gán khác. Ưu tiên hình ngay trong đề.

#tab(
  [Chín ký hiệu QPSK ứng với một mẫu ADC, theo thứ tự truyền],
  (1fr, 1.2fr, 1.6fr, 2.3fr),
  [Khối],
  [Từ mã],
  [Ba cặp bit],
  [Ba pha của sóng mang],
  [001],
  [101001],
  [$10,10,01$],
  [$-45 degree,-45 degree,135 degree$],
  [100],
  [110100],
  [$11,01,00$],
  [$45 degree,135 degree,-135 degree$],
  [110],
  [101110],
  [$10,11,10$],
  [$-45 degree,45 degree,-45 degree$],
)

*(d) Băng thông.* Một mẫu cho $3 times 6=18$ bit mã. Do đó $R_b=18$ kbit/s và $R_s=18/2=9$ kBd. Với $r=0.3$, lấy $B=(1+0.3) times 9=11.7$ kHz.

#ans[ADC tạo 8 kbit/s. Sau đệm có 9 kbit/s, sau mã hóa có 18 kbit/s. Chín ký hiệu mỗi mẫu cần băng thông thông dải 11,7 kHz. Bỏ qua bit đệm sẽ đếm thiếu một ký hiệu mỗi mẫu.]

#key[Trong Calculate, nhập $1 div (5 div 256)$ rồi =. Chọn Base-N, DEC, nhập 51 rồi =, đổi sang BIN được 110011. Thêm hai số 0 ở đầu. Trở lại Calculate, nhập $3 times 6 times 1000 div 2 times 1.3$ rồi =, được 11 700 Hz.]

// Đề tự luyện và đáp án

// Mỗi hàng gồm đề, bốn lựa chọn, đáp án, trang đối chiếu và lời giải.
#let practice = (
  (
    [A 15 kHz low-pass signal is sampled at the Nyquist rate and quantized to 1,024 levels. What is the minimum fixed-length PCM bit rate?],
    ([150 kbit/s], [240 kbit/s], [300 kbit/s], [480 kbit/s]),
    "C",
    <p4-1>,
    [Lấy mẫu ở $2 times 15=30$ kHz. Mỗi mẫu cần $log_2 1024=10$ bit. Tốc độ PCM bằng $30 times 10=300$ kbit/s.],
  ),
  (
    [Which pulse parameter carries the message in pulse-position modulation when the pulse shape stays fixed?],
    ([Time offset], [Amplitude], [Width], [Binary word]),
    "A",
    <t4-1>,
    [PPM dịch vị trí xung so với mốc thời gian. Thay đổi chiều cao là PAM, thay đổi độ rộng là PWM, biểu diễn bằng từ nhị phân là PCM.],
  ),
  (
    [Ten FDM channels occupy 4 kHz each. Adjacent channels are separated by 600 Hz guard bands. No outer guards are used. Find the total bandwidth.],
    ([40 kHz], [46 kHz], [46.6 kHz], [45.4 kHz]),
    "D",
    <p4-2>,
    [Giữa 10 kênh có 9 khoảng. Đổi $600$ Hz thành $0.6$ kHz rồi tính $10 times 4+9 times 0.6=45.4$ kHz.],
  ),
  (
    [Two synchronous TDM inputs run at 100 and 300 kbit/s. With one-bit slots and no overhead, how many bits are in the shortest frame?],
    ([3], [4], [8], [400]),
    "B",
    <p4-7>,
    [Chia hai tốc độ cho 100 được tỉ lệ $1:3$. Khung ngắn nhất có một khe chậm và ba khe nhanh, tổng cộng 4 bit.],
  ),
  (
    [A T1 frame contains 24 eight-bit voice slots and one framing bit. What line rate results from 8,000 frames per second?],
    ([1.536 Mbit/s], [1.544 Mbit/s], [1.920 Mbit/s], [2.048 Mbit/s]),
    "B",
    <t4-5>,
    [Mỗi khung có $24 times 8+1=193$ bit. Tốc độ $193 times 8000=1 544 000$ bit/s. Nếu bỏ bit định khung sẽ thiếu 8 kbit/s.],
  ),
  (
    [A finite-energy waveform has energy $pi$. What is the energy of the waveform obtained by multiplying all amplitudes by $-2$?],
    ([$-2pi$], [$pi$], [$2pi$], [$4pi$]),
    "D",
    <p5-1>,
    [Trong tích phân năng lượng, bình phương độ lớn hệ số cho $abs(-2)^2=4$. Do đó $E'=4 E=4pi$.],
  ),
  (
    [A Gaussian variable has mean 4 and standard deviation 3. Which expression equals the probability that it is at most zero?],
    ([$Q(4/3)$], [$Q(3/4)$], [$1-Q(4/3)$], [$Q(0)$]),
    "A",
    <p5-4>,
    [Chuẩn hóa $z=(0-4)/3=-4/3$. Đuôi trái tại $-4/3$ bằng đuôi phải tại $4/3$ do đối xứng, nên xác suất bằng $Q(4/3) approx 0.09121$.],
  ),
  (
    [For a normalized zero-ISI pulse with symbol period $T$, what must the pulse value be at every nonzero integer multiple of $T$?],
    ([$1$], [$-1$], [$0$], [$1/2$]),
    "C",
    <t5-5>,
    [Mẫu mong muốn có $h(0)=1$. Để mọi ký hiệu lân cận không góp vào mẫu này, từng giá trị $h(k T)$ phải bằng 0 khi $k$ nguyên khác 0.],
  ),
  (
    [A 16-PAM link carries 12,000 bit/s with a raised-cosine roll-off of 0.2. Find its one-sided baseband bandwidth.],
    ([1.5 kHz], [1.8 kHz], [3.6 kHz], [7.2 kHz]),
    "B",
    <p5-8>,
    [Mỗi xung mang 4 bit, nên $R_s=12000/4=3000$ Bd. Băng gốc một phía $W=1.2 times 3000/2=1800$ Hz.],
  ),
  (
    [Which eye-diagram feature directly indicates the vertical noise margin at a chosen sampling instant?],
    ([Eye width], [Crossing time], [Trace slope], [Eye height]),
    "D",
    <t5-7>,
    [Tại thời điểm lấy mẫu, đọc khoảng hở theo trục biên độ. Mắt càng cao thì khoảng cách có thể dành cho nhiễu càng lớn. Bề rộng liên quan đến sai lệch thời gian.],
  ),
  (
    [An OOK transmitter emits an 800 kHz carrier for each one and no carrier for a zero. At 200 kbit/s, how many carrier cycles occur in a single one bit?],
    ([4], [5], [8], [16]),
    "A",
    <p6-1>,
    [Mỗi bit kéo dài $1/(200 times 10^3)=5$ µs. Số chu kỳ trong một bit bật là $800 times 10^3 times 5 times 10^(-6)=4$.],
  ),
  (
    [Binary FSK uses mark and space frequencies 300 Hz apart. If the two tones are symmetric about the center, what is the peak frequency deviation?],
    ([75 Hz], [100 Hz], [150 Hz], [300 Hz]),
    "C",
    <t6-3>,
    [Khoảng cách hai tần số là $2 Delta f$. Độ lệch từng tần số so với tâm bằng $Delta f=300/2=150$ Hz.],
  ),
  (
    [At 2 Mbit/s and roll-off 0.2, which passband bandwidth does QPSK require under the lecture model?],
    ([0.6 MHz], [0.8 MHz], [2.4 MHz], [1.2 MHz]),
    "D",
    <p6-3>,
    [QPSK có 4 điểm nên $k=2$. Tốc độ $R_s=2/2=1$ MBd. Cả hai biên phổ chiếm $B=(1+0.2) times 1=1.2$ MHz.],
  ),
  (
    [A QPSK diagram labels quadrants I, II, III, IV as 11, 01, 00, 10. Which pair is selected for the received point $0.3-j 0.4$?],
    ([00], [10], [11], [01]),
    "B",
    <p8-6>,
    [Phần thực dương và phần ảo âm nên điểm thu ở góc phần tư IV. Theo đúng bảng nhãn trong câu hỏi, máy thu chọn 10.],
  ),
  (
    [Which quantity changes between ideal BPSK symbols when the carrier amplitude and frequency are fixed?],
    (
      [Phase by $180 degree$],
      [Pulse width],
      [Phase by $90 degree$],
      [Carrier power],
    ),
    "A",
    <t6-4>,
    [Hai dạng sóng BPSK đối dấu. Nhân sóng mang với $-1$ tương đương dịch pha $pi$ rad, tức $180 degree$.],
  ),
  (
    [A source emits one of four equally likely messages every 0.1 s. What is the average information rate?],
    ([2 bit/s], [10 bit/s], [20 bit/s], [40 bit/s]),
    "C",
    <p7-1>,
    [Bốn khả năng đồng xác suất cho $H=log_2 4=2$ bit/ký hiệu. Mỗi giây có $1/0.1=10$ ký hiệu, nên tốc độ tin là $10 times 2=20$ bit/s.],
  ),
  (
    [For which probability of a one is the entropy of a binary memoryless source highest?],
    ([0.2], [0.5], [0.8], [1]),
    "B",
    <t7-2>,
    [Entropy đạt cực đại khi hai ký hiệu đồng xác suất. Thay $p=1/2$ cho $H=-2(1/2) log_2(1/2)=1$ bit/ký hiệu.],
  ),
  (
    [Which binary code can be decoded instantaneously using the prefix rule?],
    ([0, 10, 11], [0, 01, 11], [1, 10, 00], [10, 101, 0]),
    "A",
    <t7-4>,
    [Trong A, 0 đứng riêng còn 10 và 11 bắt đầu bằng 1. Các phương án kia có từ ngắn là đầu của từ dài, lần lượt là 0, 1 và 10.],
  ),
  (
    [A Huffman step starts with weights 0.40, 0.30, 0.20 and 0.10. What is the sorted list immediately after the first merge?],
    (
      [0.70, 0.20, 0.10],
      [0.60, 0.30, 0.10],
      [0.50, 0.40, 0.10],
      [0.40, 0.30, 0.30],
    ),
    "D",
    <t7-4>,
    [Ghép hai xác suất nhỏ nhất $0.10+0.20=0.30$. Giữ 0,40 và 0,30 còn lại. Sắp lại được 0,40, 0,30, 0,30 với tổng bằng 1.],
  ),
  (
    [A source sends 2.1 million original symbols per second. Its binary code averages 1.56 bits per pair. What is the average coded bit rate?],
    ([0.780 Mbit/s], [1.516 Mbit/s], [1.638 Mbit/s], [3.276 Mbit/s]),
    "C",
    <p7-4>,
    [Số cặp mỗi giây bằng $2.1 times 10^6/2$. Nhân với 1,56 bit/cặp cho $1.05 times 1.56=1.638$ Mbit/s.],
  ),
  (
    [How many distinct codewords does a binary linear $(6,3)$ block code contain?],
    ([3], [6], [8], [64]),
    "C",
    <t8a-2>,
    [Mỗi bản tin dài $k=3$ bit sinh một từ mã. Số bản tin là $2^3=8$. Số $2^6$ đếm mọi chuỗi sáu bit, kể cả các chuỗi không hợp lệ.],
  ),
  (
    [What is the largest number of bit errors that a code with minimum Hamming distance three is guaranteed to correct?],
    ([1], [2], [3], [4]),
    "A",
    <p8-1>,
    [Số lỗi sửa được bảo đảm là $floor((3-1)/2)=1$. Nếu chỉ phát hiện lỗi thì giới hạn là $3-1=2$.],
  ),
  (
    [Exactly one bit was inverted. The syndrome equals the transpose of column five of a parity-check matrix with distinct nonzero columns. Which bit is wrong?],
    ([Bit 1], [Bit 3], [Bit 4], [Bit 5]),
    "D",
    <t8a-3>,
    [Khi chỉ sai bit $j$, vectơ lỗi chỉ có một bit 1. Tích $e H^T$ chọn đúng hàng $j$ của $H^T$. Hội chứng đã cho xác định $j=5$.],
  ),
  (
    [For a full-length binary Hamming code with four parity bits, what are the block length and the number of information bits, in that order?],
    ([(7, 4)], [(15, 11)], [(16, 12)], [(15, 4)]),
    "B",
    <t8a-4>,
    [Với $m=4$ bit kiểm tra, $n=2^4-1=15$. Số bit thông tin là $k=n-m=15-4=11$.],
  ),
  (
    [A received word has a zero CRC remainder. Which conclusion is justified from the remainder alone?],
    (
      [No bit changed],
      [One bit changed],
      [All bits are zero],
      [No error detected],
    ),
    "D",
    <p8-3>,
    [Số dư 0 nghĩa là từ nhận chia hết cho đa thức sinh. Trong Bài 8.3, mẫu lỗi cũng chia hết nên hai bit đã đổi mà phép kiểm tra vẫn cho dư 0.],
  ),
  (
    [A rate-1/2 convolutional encoder has two binary memory elements. How many states appear in a full trellis stage?],
    ([2], [3], [4], [8]),
    "C",
    <t8b-2>,
    [Hai phần tử nhớ lưu một trong $2^2=4$ cặp 00, 10, 01, 11. Bit vào chọn nhánh rời trạng thái hiện tại.],
  ),
  (
    [For the lecture encoder $(7,5)$, let the state be $(x,y)=(1,0)$ and the input be 0. Which output pair and next state result, in that order?],
    ([10 and 01], [01 and 10], [11 and 00], [00 and 01]),
    "A",
    <t8b-2>,
    [Tính $v_1=0 xor 1 xor 0=1$, $v_2=0 xor 0=0$ trước khi dịch. Ghi 10 rồi dịch, trạng thái mới là $(u,x)=(0,1)$.],
  ),
  (
    [Eight information bits enter the rate-1/2 encoder with memory two. Two zero tail bits are appended. How many coded bits are transmitted?],
    ([16], [20], [18], [24]),
    "B",
    <p8-4>,
    [Tám bit tin và hai bit đuôi chiếm 10 nhịp. Mỗi nhịp cho 2 bit nên độ dài thực phát là $2(8+2)=20$ bit.],
  ),
  (
    [Two paths enter the same Viterbi state. Path P has old metric 2 and branch cost 2. Path Q has old metric 3 and branch cost 0. Which survivor and metric are kept?],
    ([P, 2], [P, 4], [Q, 0], [Q, 3]),
    "D",
    <t8b-6>,
    [Cộng theo từng đường trước khi so. P có $2+2=4$, Q có $3+0=3$. Cùng đi vào một nút nên giữ Q với tổng chi phí 3.],
  ),
  (
    [Each 8-bit ADC sample is padded separately to a multiple of three bits, encoded with a $(6,3)$ code and sent by QPSK. How many QPSK symbols carry one sample?],
    ([4], [6], [9], [18]),
    "C",
    <p8-7>,
    [Đệm 1 bit được 9 bit, chia thành 3 khối. Mỗi khối cho 6 bit mã, tổng 18 bit. QPSK mang 2 bit/ký hiệu nên cần $18/2=9$ ký hiệu.],
  ),
)
#assert.eq(practice.len(), 30)
#let print-mc(j, item) = block(
  width: 100%,
  breakable: false,
  above: 1pt,
  below: 1pt,
)[
  #set text(size: 12.3pt, lang: "en")
  #set par(
    justify: false,
    first-line-indent: 0pt,
    leading: 0.32em,
    spacing: 0.25em,
  )
  #grid(
    columns: (23pt, 1fr),
    [#text(fill: blue, weight: "bold")[#(j + 1).]],
    [
      #item.at(0)
      #v(4pt)
      #grid(
        columns: (1fr, 1fr, 1fr, 1fr), gutter: 2pt,
        ..item
          .at(1)
          .enumerate()
          .map(((n, option)) => [*#("ABCD".at(n)).* #option])
      )
    ],
  )
]
= Đề tự luyện · 30 câu tiếng Anh <quiz>
#plain[*60 phút · Chọn một phương án mỗi câu.* Câu hỏi biên soạn từ các dạng đã học, không phải đề thi chính thức. Bấm giờ và che phần lời giải ở tr. #pg(<solutions>).]
#for k in range(3) {
  if k > 0 {
    pagebreak()
    heading(
      level: 2,
    )[Questions #(10 * k + 1)–#(10 * k + 10) · Choose the best answer.]
  }
  for j in range(10 * k, 10 * k + 10) {
    v(1fr)
    print-mc(j, practice.at(j))
  }
  v(1fr)
}
= Lời giải đề tự luyện <solutions>
#for k in range(2) {
  if k > 0 { pagebreak() }
  let start = 15 * k
  block(width: 100%, fill: tint, inset: (x: 4pt, y: 6pt))[
    #set text(11.6pt, weight: "bold", fill: blue)
    #set par(first-line-indent: 0pt, justify: false)
    #grid(columns: (1fr,) * 15, align: center, ..range(start, start + 15).map(
        j => [#(j + 1) #practice.at(j).at(2)],
      ))
  ]
  for j in range(start, start + 15) {
    v(1fr)
    let item = practice.at(j)
    block(width: 100%, breakable: false, above: 1pt, below: 1pt)[
      #set text(12pt)
      #set par(first-line-indent: 0pt, leading: 0.32em, justify: true)
      #grid(
        columns: (41pt, 1fr, 31pt),
        gutter: 4pt,
        [#text(fill: blue, weight: "bold")[#(j + 1). #item.at(2)]],
        item.at(4),
        [#align(right)[#text(10.5pt)[tr. #pg(item.at(3))]]],
      )
    ]
  }
  v(1fr)
}

// Thuật ngữ và danh mục

= Từ khóa và chữ viết tắt · A–I <gloss>

#let lexicon(rows) = {
  set par(
    first-line-indent: 0pt,
    justify: false,
    leading: 0.22em,
    spacing: 0.15em,
  )
  set text(11.6pt)
  let cols = (0.92fr, 1.03fr, 20pt)
  block(fill: tint, inset: (x: 3pt, y: 4pt), width: 100%)[
    #grid(columns: cols, gutter: 6pt, align: (
        left,
        left,
        right,
      ), [*English*], [*Nghĩa trong học phần*], [*Tr.*])
  ]
  for (term, meaning, tag) in rows {
    v(1fr)
    grid(columns: cols, gutter: 6pt, align: (left, left, right), link(
        tag,
        term,
      ), meaning, pg(tag))
    v(1fr)
    line(length: 100%, stroke: 0.3pt + luma(83%))
  }
}
#lexicon((
  (
    [*ADC* · Analog-to-digital converter],
    [Bộ chuyển đổi tương tự sang số],
    <t4-3>,
  ),
  ([Aliasing], [Chồng phổ do lấy mẫu thiếu], <t4-2>),
  ([Antipodal signals], [Hai tín hiệu đối cực, ngược dấu], <t5-4>),
  (
    [*ARQ* · Automatic repeat request],
    [Yêu cầu truyền lại khi phát hiện lỗi],
    <t8a-1>,
  ),
  ([*ASK* · Amplitude shift keying], [Khóa dịch biên độ], <t6-2>),
  ([*AWGN* · Additive white Gaussian noise], [Nhiễu Gauss trắng cộng], <t5-1>),
  ([Baseband bandwidth], [Băng thông băng gốc một phía], <t5-6>),
  ([Baud rate, symbol rate], [Số ký hiệu mỗi giây], <t6-1>),
  ([*BER* · Bit error rate], [Tỉ lệ bit lỗi], <t5-4>),
  ([*BM* · Branch metric], [Chi phí trên một nhánh], <t8b-6>),
  ([*BPF* · Band-pass filter], [Bộ lọc thông dải], <t6-3>),
  ([*BPSK* · Binary phase shift keying], [Khóa dịch pha nhị phân], <t6-4>),
  ([*BSC* · Binary symmetric channel], [Kênh nhị phân đối xứng], <t8b-5>),
  ([Capacity], [Dung lượng kênh, tính bằng bit/s], <t7-2>),
  ([*CAS* · Channel associated signaling], [Báo hiệu gắn với kênh], <t4-5>),
  (
    [*CDF* · Cumulative distribution function],
    [Hàm phân phối tích lũy],
    <t5-2>,
  ),
  ([*CDM* · Code division multiplexing], [Ghép kênh phân chia theo mã], <t4-4>),
  ([Code rate], [Tỉ số bit thông tin trên bit mã], <t8a-2>),
  ([Coding gain], [Độ lợi mã hóa ở cùng xác suất lỗi], <t8a-1>),
  ([Constellation], [Chòm sao tín hiệu trên mặt phẳng I–Q], <t6-4>),
  ([Convolutional code], [Mã chập, bộ mã có nhớ], <t8b-1>),
  ([Coset leader], [Mẫu lỗi đại diện của một lớp kề], <t8a-3>),
  ([*CRC* · Cyclic redundancy check], [Kiểm tra dư thừa theo chu kỳ], <t8a-5>),
  ([Decision threshold], [Ngưỡng quyết định của máy thu], <t5-4>),
  ([*DSB* · Double sideband], [Hai dải biên quanh sóng mang], <p6-10>),
  ([Entropy], [Lượng tin trung bình mỗi ký hiệu], <t7-1>),
  ([Eye diagram], [Giản đồ mắt], <t5-7>),
  (
    [*FDM* · Frequency division multiplexing],
    [Ghép kênh phân chia theo tần số],
    <t4-4>,
  ),
  (
    [*FEC* · Forward error correction],
    [Sửa lỗi tại phía thu nhờ bit dư],
    <t8a-1>,
  ),
  ([Frame rate], [Số khung trong một giây], <p4-6>),
  ([*FSK* · Frequency shift keying], [Khóa dịch tần số], <t6-3>),
  ([Generator matrix], [Ma trận sinh từ mã], <t8a-2>),
  ([Guard band], [Dải bảo vệ giữa các kênh kề], <p4-2>),
  ([Hamming distance], [Số vị trí khác nhau giữa hai từ], <t8a-2>),
  (
    [*I/Q* · In-phase / quadrature],
    [Hai thành phần đồng pha và vuông pha],
    <t6-4>,
  ),
  ([*ISI* · Intersymbol interference], [Nhiễu xuyên ký hiệu], <t5-5>),
))

= Từ khóa và chữ viết tắt · L–Z <gloss2>
#lexicon((
  ([Line rate], [Tốc độ trên đường truyền, kể cả bit phụ], <t4-5>),
  ([*LPF* · Low-pass filter], [Bộ lọc thông thấp], <t6-3>),
  ([*LSB* · Least significant bit], [Bit có trọng số thấp nhất], <t4-3>),
  ([Mark / space frequency], [Tần số ứng với bit 1 và bit 0], <p6-2>),
  (
    [*ML* · Maximum likelihood],
    [Chọn chuỗi làm xác suất nhận lớn nhất],
    <t8b-5>,
  ),
  ([*MSB* · Most significant bit], [Bit có trọng số cao nhất], <t8a-6>),
  ([Nyquist sampling rate], [Tốc độ lấy mẫu Nyquist], <t4-2>),
  ([*OOK* · On-off keying], [Khóa bật và tắt sóng mang], <t6-2>),
  ([Overhead], [Số bit phụ ngoài dữ liệu hữu ích], <p4-8>),
  ([*PAM* · Pulse amplitude modulation], [Điều chế biên độ xung], <t5-6>),
  ([Parity-check matrix], [Ma trận kiểm tra chẵn lẻ], <t8a-3>),
  ([Passband bandwidth], [Băng thông sau khi dịch lên sóng mang], <t6-1>),
  ([*PCM* · Pulse code modulation], [Điều chế mã xung], <t4-2>),
  ([*PDF* · Probability density function], [Hàm mật độ xác suất], <t5-2>),
  ([*PM* · Path metric], [Chi phí tích lũy của đường đi], <t8b-6>),
  ([*PPM* · Pulse position modulation], [Điều chế vị trí xung], <t4-1>),
  ([Prefix-free code], [Không từ mã nào là tiền tố của từ khác], <t7-4>),
  ([*PSD* · Power spectral density], [Mật độ phổ công suất], <t5-1>),
  ([*PSK* · Phase shift keying], [Khóa dịch pha], <t6-4>),
  ([*PWM* · Pulse width modulation], [Điều chế độ rộng xung], <t4-1>),
  (
    [*QAM* · Quadrature amplitude modulation],
    [Điều chế biên độ vuông góc],
    <t6-5>,
  ),
  ([Q-function], [Diện tích đuôi phải của chuẩn tắc], <t5-3>),
  (
    [*QPSK* · Quadrature phase shift keying],
    [Khóa dịch pha bốn trạng thái],
    <t6-4>,
  ),
  ([Quantization step], [Khoảng cách giữa hai mức lượng tử kế tiếp], <t4-2>),
  ([*RC* · Raised cosine], [Đáp ứng cosin nâng], <t5-5>),
  ([Roll-off factor], [Hệ số cuộn phổ, quyết định phần băng dư], <t5-5>),
  ([Self-information], [Lượng tin riêng của một kết quả], <t7-1>),
  (
    [*SNR* · Signal-to-noise ratio],
    [Tỉ số công suất tín hiệu trên nhiễu],
    <t6-6>,
  ),
  ([Source extension], [Lập nguồn bậc cao bằng cách ghép ký hiệu], <t7-3>),
  ([Survivor path], [Đường được giữ lại tại một nút], <t8b-6>),
  ([Syndrome], [Hội chứng dùng khi kiểm tra từ nhận], <t8a-3>),
  ([Tail bits], [Bit đuôi đưa bộ nhớ về trạng thái cuối], <p8-4>),
  (
    [*TDM* · Time division multiplexing],
    [Ghép kênh phân chia theo thời gian],
    <t4-4>,
  ),
  ([Traceback], [Truy vết ngược để đọc dãy bit vào], <p8-5>),
  ([Trellis], [Lưới trạng thái theo thời gian], <t8b-2>),
  (
    [*WDM* · Wavelength division multiplexing],
    [Ghép kênh phân chia theo bước sóng],
    <t4-4>,
  ),
  ([*XOR* · Exclusive OR], [Cộng từng bit theo modulo 2], <calc5>),
))

#let folio(kind, names) = context {
  let items = query(figure.where(kind: kind))
  assert.eq(items.len(), names.len())
  set par(first-line-indent: 0pt, justify: false, leading: 0.22em, spacing: 0pt)
  set text(if kind == image { 12.5pt } else { 11.5pt })
  for (j, item) in items.enumerate() {
    let dest = item.location()
    let no = str(j + 1)
    v(1fr)
    link(dest, block(width: 100%)[
      #box(width: 24pt)[*#no*]#text(fill: ink, names.at(j)) #box(
        width: 1fr,
        repeat[. ],
      ) #strong(str(dest.page()))
    ])
    v(1fr)
  }
}

= Danh mục hình <figlist>
#folio(image, (
  [Đọc độ rộng, vị trí, biên độ và từ mã của xung],
  [Các khối và đồng hồ trên một kênh PCM],
  [Bảng đấu nối quang và anten trạm mặt đất Raisting],
  [Sợi quang và cặp mô-đun thu phát hai chiều],
  [So sánh khung T1 và E1],
  [Bài 4.2 · Dải bảo vệ trong FDM],
  [Bài 4.6 · Phân chia khe theo byte trong TDM],
  [Bài 4.9 · Ghép mười nguồn ECG],
  [Hai mật độ mẫu thu và miền quyết định sai],
  [So sánh tín hiệu đơn cực và đối cực],
  [Phổ raised-cosine khi thay hệ số cuộn phổ],
  [Giản đồ mắt và thời điểm lấy mẫu],
  [Nguồn quang và thiết bị đo trên bàn thí nghiệm],
  [So sánh BER của hai dạng tín hiệu],
  [Bài 5.1 · Dấu, dịch thời gian và biên độ xung sin],
  [Bài 5.3 · CDF của số lần xuất hiện mặt ngửa],
  [Bài 5.4 · Ba miền xác suất dưới cùng đường Gauss],
  [Bài 5.7 · Các điểm triệt của xung sinc],
  [Mô-đun SFP+ và cấu tạo bên trong QSFP],
  [Hai cách thu FSK],
  [Đọc chòm sao PSK và QAM],
  [Bài 6.1 · Dạng sóng OOK theo thời gian],
  [Bài 6.10 · Hai biên phổ sau điều chế],
  [Vị trí của bộ mã nguồn và bộ mã kênh],
  [Entropy của nguồn nhị phân],
  [Bài 7.5 · Cây Huffman sáu thông báo],
  [Bài 8.3 · Hai lỗi không bị CRC phát hiện],
  [Bộ mã chập (7, 5) và hai phần tử nhớ],
  [Sơ đồ chuyển trạng thái khi vào 0 hoặc 1],
  [Bài 8.4 · Đường mã hóa và hai bit đuôi],
  [Hai cặp thu sai trong ví dụ giải mã trên lớp],
  [Bài 8.5 · Lưới Viterbi và đường truy vết],
  [Bài 8.6 · Dòng bit qua bộ CRC và bộ QPSK],
))

= Danh mục bảng <tablist>
#folio(table, (
  [Cụm từ quyết định giới hạn và đơn vị],
  [PCM và tốc độ ghép kênh],
  [Băng gốc và thông dải],
  [Phép tính mã khối, Hamming và CRC],
  [Cài đặt máy tính],
  [Bài 4.8 · Tốc độ đo xa trên máy tính],
  [Bài 5.4 · Dùng Normal CD với cận hữu hạn],
  [Bài 7.4 · Tính hiệu suất mã bậc hai trên máy tính],
  [Bài 8.6 · Chia CRC trong Base-N],
  [Phân biệt bốn kiểu điều chế xung],
  [Nhận dạng các phương pháp ghép kênh],
  [Tín hiệu trong một cuộc gọi nội hạt],
  [Các bậc ghép kênh Bắc Mỹ],
  [Phân loại tín hiệu năng lượng và công suất],
  [Xác suất rời rạc và phân phối tích lũy],
  [Hệ số của bộ thu tương quan],
  [Công thức băng gốc theo dữ kiện],
  [Bài 5.3 · Phân bố số lần ngửa],
  [Bài 5.4 · Cận nhập trực tiếp của Normal CD],
  [So sánh các phương án PAM],
  [Nhận dạng điều chế từ dạng sóng và chòm sao],
  [Hai cách gán nhãn QPSK trong tài liệu],
  [Ba ví dụ phân bổ cùng dải tần 100 kHz],
  [Xác suất lỗi của bộ thu phối hợp],
  [Bài 6.3 · Băng thông theo bậc điều chế],
  [Bài 6.9 · Chọn điều chế cho tuyến 12 Mbit/s],
  [Mã hóa theo cặp ở ví dụ trên lớp],
  [Mã hóa theo nhóm ba ký hiệu],
  [Hai cách lập mã cho cùng nguồn trong bài giảng],
  [Bài 7.3 · Từ mã và đóng góp vào entropy],
  [Bài 7.4 · Huffman bậc hai cho nguồn nhị phân],
  [Bài 7.5 · Năm bước ghép cây],
  [Bài 7.7 · Mã có độ dài trung bình bằng entropy],
  [Bài 7.9 · Mã tiền tố cho chín cặp],
  [Cơ chế xử lý gói lỗi],
  [Bảng chuẩn của mã khối (6, 3)],
  [Các đa thức CRC trong 4G và 5G],
  [Bài 8.2 · Chia đa thức ở phía phát],
  [Bài 8.3 · Chia đa thức ở hai đầu tuyến],
  [Trạng thái kế và cặp bit phát],
  [Mã hóa bằng cửa sổ ba bit],
  [Tính hai dãy mã chập theo cột],
  [Bài 8.4 · Truy theo bảng chuyển trạng thái],
  [Bài 8.5 · Tám nhánh và khoảng cách Hamming],
  [Bài 8.5 · Tính chi phí vào từng nút],
  [Bài 8.6 · Giải điều chế theo dấu I và Q],
  [Bài 8.7 · Chín ký hiệu QPSK của một mẫu ADC],
))

// Chỉ mục bài giảng và nguồn tài liệu

= Đối chiếu theo trang bài giảng <indexslides>
#let slideentry(num, title, segments) = block(
  width: 100%,
  above: 5pt,
  below: 4pt,
  breakable: false,
)[
  #set par(
    first-line-indent: 0pt,
    justify: false,
    leading: 0.24em,
    spacing: 0.2em,
  )
  #set text(11.6pt)
  #block(
    inset: (x: 4pt, y: 3pt),
    fill: tint,
    width: 100%,
  )[*#num · #title* #h(1fr) *Tr. ôn*]
  #for (a, b, c) in segments {
    grid(
      columns: (94pt, 1fr, 24pt),
      align: (left, left, right),
      [#a], link(c, b), pg(c),
    )
    v(0.8pt)
  }
]

Cột trái ghi trang bài giảng, tính từ bìa. Cột phải chỉ trang ôn tương ứng.

#slideentry([4], [Digital Transmission of Analog Signals], (
  ([3–9], [Truyền dẫn tương tự, truyền dẫn số, các dạng xung], <t4-1>),
  ([9–17], [Lấy mẫu, lượng tử hóa và mã PCM], <t4-2>),
  ([15–19], [Ví dụ tính PCM và đổi điện áp ra từ mã ADC], <t4-3>),
  ([20–27, 31–36], [Ghép kênh, đồng bộ và phân chia tài nguyên], <t4-4>),
  ([28–42], [Khung T1, E1, bit dữ liệu và bit báo hiệu], <t4-5>),
  ([43–45], [Báo hiệu nội hạt và liên tổng đài], <t4-6>),
  ([46–49], [Phân cấp ghép kênh], <t4-7>),
))
#slideentry([5], [Basic Digital Baseband Modulations], (
  ([3–7], [Năng lượng, công suất và nhiễu], <t5-1>),
  ([8–17], [Biến ngẫu nhiên và các mômen], <t5-2>),
  ([18–20], [Mật độ Gauss, đối xứng và hàm Q], <t5-3>),
  ([21–44], [Thu tương quan, thống kê mẫu quyết định, xác suất lỗi], <t5-4>),
  ([45–50], [ISI, xung Nyquist, RC và RRC], <t5-5>),
  ([50–53, 57–58], [Số mức PAM và băng thông], <t5-6>),
  ([54–58], [Độ mở mắt và ảnh hưởng của sai lệch lấy mẫu], <t5-7>),
))
#slideentry([6], [Basic Passband Digital Modulations], (
  ([3–10, 22–25], [Tốc độ ký hiệu và hai biên phổ], <t6-1>),
  ([9–13], [ASK, OOK và ứng dụng], <t6-2>),
  ([14–18], [FSK và hai bộ thu], <t6-3>),
  ([19–25], [Pha, điều chế vi sai, chòm sao PSK], <t6-4>),
  ([13, 16, 23, 26–28], [QAM và ba ví dụ về băng thông], <t6-5>),
  ([29–35], [Ngưỡng và xác suất lỗi], <t6-6>),
))
#slideentry([7], [Introduction to Information Theory], (
  ([3–12], [Lượng tin, entropy, tốc độ tin], <t7-1>),
  ([13–22], [Điều kiện truyền và ghép nhóm ký hiệu], <t7-2>),
  ([23–28], [Shannon–Fano, Huffman, hiệu suất và sai số làm tròn], <t7-4>),
))
#slideentry([8a], [Linear Block Codes], (
  ([3–6, 39], [Mục tiêu mã hóa kênh và cách đọc độ lợi], <t8a-1>),
  ([7–13], [Tuyến tính, ma trận sinh, khoảng cách], <t8a-2>),
  ([13–20], [Ma trận kiểm tra, bảng chuẩn và hội chứng], <t8a-3>),
  ([21–24], [Hamming và vị trí bit kiểm tra], <t8a-4>),
  ([25–38], [Mã vòng, ví dụ (7, 4), phép chia và mô phỏng CRC], <t8a-5>),
))
#slideentry([8b], [Convolutional Codes], (
  ([4–9], [Đọc bộ nhớ và nhánh cộng modulo 2], <t8b-1>),
  ([10–17], [Hai ví dụ mã hóa], <t8b-3>),
  ([18–23], [Sơ đồ trạng thái và lưới], <t8b-2>),
  ([24–26], [Kênh đối xứng, hợp lý cực đại], <t8b-5>),
  ([27–30], [Cập nhật chi phí, truy vết và mô phỏng Viterbi], <t8b-6>),
))

= Tài liệu tham khảo <refs>
#let refrow(i, contents) = block(
  width: 100%,
  above: 6pt,
  below: 6pt,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.33em)
  #set text(size: 12pt)
  #grid(
    columns: (28pt, 1fr),
    [*#("[" + str(i) + "]")*], contents,
  )
]
== Bài giảng và bài tập chính
Bộ môn Viễn thông – Mạng, Khoa Điện tử – Viễn thông, Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM. Phạm vi và hình thức thi theo thông báo _Final Examination Announcement_ của giảng viên lớp 24DTV_DKD2.

#refrow(
  1,
)[Đặng Lê Khoa, “Digital Transmission of Analog Signals,” _Communication Systems_, bài 4, 49 trang. Bài tập đi kèm _Pulse Code Modulation_, câu 1–9. Lời giải từ tr. #pg(<p4-1>).]
#refrow(
  2,
)[Đặng Lê Khoa, “Basic Digital Baseband Modulations,” _Communication Systems_, bài 5, 58 trang. Bài tập cùng tên, câu 1–10. Lời giải từ tr. #pg(<p5-1>).]
#refrow(
  3,
)[Đặng Lê Khoa, “Basic Passband Digital Modulations,” _Communication Systems_, bài 6, 35 trang. Bài tập _Basic Digital Passband Modulation_, câu 1–10. Lời giải từ tr. #pg(<p6-1>).]
#refrow(
  4,
)[Đặng Lê Khoa, “Introduction to Information Theory,” _Communication Systems_, bài 7, 28 trang. Bài tập cùng tên, câu 1–9. Lời giải từ tr. #pg(<p7-1>).]
#refrow(
  5,
)[Đặng Lê Khoa, “Linear Block Codes,” _Communication Systems_, bài 8a, 39 trang. Bài tập _Linear Block Codes and Convolutional Codes_, câu 1–3. Lời giải từ tr. #pg(<p8-1>).]
#refrow(
  6,
)[Đặng Lê Khoa, “Convolutional Codes,” _Communication Systems_, bài 8b, 30 trang. Bài tập chung chương 8, câu 4–5, và hai bài tổng hợp 6–7. Lời giải từ tr. #pg(<p8-4>).]

== Hướng dẫn sử dụng máy tính
#let casio-url = "https://support.casio.com/global/vi/fx/manual/fx-580VNX_VI/"
#let manual(suffix, title) = link(casio-url + suffix, title)
#refrow(
  7,
)[CASIO Computer Co., Ltd., #link(casio-url)[_fx-580VN X ClassWiz · Hướng dẫn sử dụng_], bản tiếng Việt, truy cập ngày 13/12/2026. Các mục tra cứu theo thứ tự C1–C5 dưới đây.]
#block(width: 100%, inset: (left: 28pt))[
  #set text(11.8pt)
  #set par(first-line-indent: 0pt, justify: false, spacing: 0.42em)
  #grid(
    columns: (23pt, 1fr, 23pt),
    row-gutter: 4pt,
    align: (left, left, right),
    [C1],
    [#manual("calculation_calculator/configuring_calculator/")[Cài đặt máy] · #manual("basic_calculations/memory_functions/")[Bộ nhớ và biến]],
    pg(<calc1>),

    [C2],
    [#manual(
      "function_calculations/exponential_functions/logarithmic.html",
    )[Hàm lôgarit]],
    pg(<calc2>),

    [C3],
    [#manual("function_calculations/integration_calculations/")[Tích phân] · #manual("using_calculation_modes/distribution_calculations/")[Phân phối chuẩn và nhị thức]],
    pg(<calc3>),

    [C4],
    [#manual(
      "function_calculations/rectangular_polar/",
    )[Tọa độ chữ nhật và tọa độ cực]],
    pg(<calc4>),

    [C5],
    [#manual(
      "using_calculation_modes/base-n/",
    )[Tính toán cơ số n và phép toán logic]],
    pg(<calc5>),
  )
]
== Ví dụ về môi trường truyền dẫn
#refrow(
  8,
)[Khổng Văn Đạt và cộng sự, _Truyền thông quang_, Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM, năm học 2020–2021. Đối chiếu vai trò sợi dẫn và thiết bị ghép kênh quang.]
#refrow(
  9,
)[Đặng Khôi Nguyên và cộng sự, _Hệ thống và đặc tính của truyền thông quang_, tr. 6–8. Đối chiếu đường đi của tín hiệu qua khối phát và thu quang ở Bài 4 và Bài 6.]

= Nguồn ảnh thiết bị và thí nghiệm <credits>
#let photo-credit(who, file, workname, code, license) = block(
  width: 100%,
  above: 6pt,
  below: 6pt,
  breakable: false,
)[
  #set par(
    first-line-indent: 0pt,
    justify: false,
    leading: 0.34em,
    spacing: 0.24em,
  )
  #set text(size: 11.7pt)
  #grid(
    columns: (1fr, 83pt),
    gutter: 7pt,
    align: (left, right),
    [*#who* · #link("https://commons.wikimedia.org/wiki/File:" + file, workname)],
    link("https://creativecommons.org/" + license + "/", code),
  )
]
Các ảnh dưới đây là ảnh chụp thực tế trên Wikimedia Commons. Trong mỗi cặp, tên ảnh thứ nhất ứng với ảnh bên trái. Chọn tên ảnh để mở trang gốc, chọn mã giấy phép để đọc điều kiện sử dụng.

== Hình 3 · Hai môi trường truyền dẫn
#photo-credit(
  [Patrick Finnegan],
  "Fiber_patch_panel_%2814072890962%29.jpg",
  [Fiber patch panel],
  [CC BY 2.0],
  "licenses/by/2.0",
)
#photo-credit(
  [Richard Bartz, Munich / Makro Freak],
  "Erdfunkstelle_Raisting_2.jpg",
  [Erdfunkstelle Raisting 2],
  [CC BY-SA 2.5],
  "licenses/by-sa/2.5",
)
Bảng đấu nối cho biết điểm kết nối vật lý của tuyến cáp. Anten ở trạm mặt đất trao đổi sóng với vệ tinh. Để nhận diện FDM hay TDM, cần biết kênh được chia theo tần số hay thời gian. Xem tr. #pg(<v4-1>).

== Hình 4 · Sợi dẫn và mô-đun hai chiều
#photo-credit(
  [Cjp24],
  "12_Optical_fibers_(2).jpg",
  [12 optical fibers (2)],
  [CC BY-SA 4.0],
  "licenses/by-sa/4.0",
)
#photo-credit(
  [OUSENT],
  "Ousent_Optical_Transceiver_BIDI_SFP_01.jpg",
  [Optical Transceiver BIDI SFP 01],
  [CC BY-SA 4.0],
  "licenses/by-sa/4.0",
)
Màu vỏ giúp nhận dạng các sợi riêng. Trong WDM, đại lượng dùng để tách các kênh quang cùng truyền trên một sợi là bước sóng. Xem tr. #pg(<t4-4>).

== Hình 13 · Bàn thí nghiệm truyền thông quang
#photo-credit(
  [NiamhTalking90],
  "Connecting_a_laser_%26_optical_fibres_to_an_optical_communications_system_testbed.jpg",
  [Connecting a laser & optical fibres to an optical communications system testbed],
  [CC BY-SA 4.0],
  "licenses/by-sa/4.0",
)
#photo-credit(
  [NiamhTalking90],
  "Adjusting_a_power_meter_at_an_optical_communications_system_testbed.jpg",
  [Adjusting a power meter at an optical communications system testbed],
  [CC BY-SA 4.0],
  "licenses/by-sa/4.0",
)
Đọc đơn vị của thiết bị trước khi diễn giải số đo. Công suất thu chưa cho biết số bit quyết định sai. Để tìm tỉ lệ lỗi thực nghiệm cần so bit thu với bit đã phát. Xem tr. #pg(<v5-1>).

== Hình 19 · Mô-đun phát và thu
#photo-credit(
  [Dmitry Nosachev],
  "LR-Link_10GBASE-SR_SFP%2B_transceiver.jpg",
  [LR-Link 10GBASE-SR SFP+ transceiver],
  [CC BY-SA 4.0],
  "licenses/by-sa/4.0",
)
#photo-credit(
  [Dragon Sully],
  "Disassembled_QSFP_transciever.jpg",
  [Disassembled QSFP transceiver],
  [CC0 1.0],
  "publicdomain/zero/1.0",
)
Ở ví dụ OOK, thông tin nhị phân thể hiện ở hai mức bật và tắt nguồn sáng. Hình dáng mô-đun không đủ để suy ra cách điều chế của một liên kết cụ thể. Xem tr. #pg(<t6-2>).
