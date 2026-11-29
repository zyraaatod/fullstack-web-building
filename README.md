# fullstack-web-building

Satu skill Agent Skills untuk merancang dan membangun website/web app yang terasa spesifik, rapi, dan selesai—bukan template AI generik. Skill ini berfokus pada variabel anti-slop-web-design: desain brief-first, Taste profile, anti-berantakan, anti-gradasi murahan, motion stack (GSAP/ScrollTrigger, Motion, Lenis, parallax), skeleton shimmer, visual feedback, Floating Pill, Command Palette, serta anatomy landing page dan praktik web modern.

Skill ini mengikuti format [Agent Skills](https://agentskills.io/): satu folder dengan `SKILL.md` bermetadata `name` dan `description`, plus `references/`. Format ini dipakai oleh banyak agent coding lintas platform.

## Isi repo

```
skills/anti-slop-web-design/
├── SKILL.md                    # instruksi utama + quality gates
├── agents/openai.yaml          # metadata tampilan untuk agent OpenAI/Codex
└── references/
    ├── project-intake.md       # pertanyaan brief, minimum brief, checklist gate
    └── taste.md                # template profil selera user (.deslop/taste.md)
install.sh                      # pasang ke beberapa lokasi skill agent
AGENTS.md                       # petunjuk untuk agent yang membaca AGENTS.md
LICENSE                         # MIT
```

## Keunggulan

- **Brief-first, bukan tebak-tebakan.** Pertanyaan wajib "konsep thema apa yang akan di gunakan?" dan intake ringkas mengumpulkan tujuan, audiens, konten, dan kendala sebelum menyentuh kode.
- **Taste profile yang persisten.** Pilihan, penolakan, dan pengecualian user disimpan di `.deslop/taste.md` dan mengalahkan checklist generik—tetapi tidak pernah mengecualikan keterbacaan dan kontras.
- **Anti-slop dengan kriteria observable.** "Hero + tiga kartu", glass/blob dekoratif, badge acak, copy palsu, metrik rekaan, dan motion tanpa tujuan ditolak berdasarkan alasan, bukan selera semata.
- **Anti-berantakan yang terukur.** Satu grid, satu spacing scale, peran tipografi, box gambar stabil, dan pemeriksaan overflow/overlap di 360/768/1440 px termasuk long-content case.
- **Anti-gradasi murahan.** Gradien hanya boleh untuk depth, state, atau data; maksimal dua stop dari palet, kontras diverifikasi, dan pengecualian harus tercatat di Taste profile.
- **Spesifikasi interaksi modern.** GSAP + ScrollTrigger dengan cleanup dan `matchMedia`, Motion untuk state komponen, Lenis dengan integrasi ScrollTrigger yang benar, parallax yang dibatasi dan GPU-friendly, skeleton shimmer yang tidak menggeser layout, feedback <100 ms, Floating Pill, dan Command Palette yang benar-benar berfungsi.
- **Anatomy landing page.** Urutan section mengikuti keraguan pengunjung, satu aksi utama per viewport, dan tidak ada section tanpa pekerjaan.
- **Jujur soal verifikasi.** Setiap gate menuntut bukti; jika lint/build/preview tidak bisa dijalankan, keterbatasannya harus dinyatakan, bukan diklaim lolos.
- **Logo tanpa emoji.** Aturan eksplisit: pakai SVG/XML atau aset ikon proper, dengan nama aksesibel dan stroke/grid konsisten.
- **Portable lintas agent.** Satu SKILL.md standar dapat dipakai opencode, Claude Code, Codex, dan agent lain yang membaca SKILL.md/AGENTS.md.

## Kekurangan

- **Berat untuk tugas kecil.** Banyak pertanyaan dan gate bisa terasa berlebihan untuk bug satu baris atau perubahan copy tanpa dampak visual.
- **Butuh keputusan user.** Skill sengaja berhenti dan bertanya; tidak cocok untuk request "langsung jadi" tanpa brief atau delegasi eksplisit.
- **Butuh disiplin konteks.** Taste profile baru efektif jika user konsisten mengoreksi dan agent benar-benar menulisnya ke `.deslop/taste.md`.
- **Motion bisa over-engineering.** GSAP, Lenis, dan parallax tidak diperlukan untuk situs sederhana; tanpa penilaian, daftar fitur ini bisa mendorong animasi yang tidak perlu.
- **Bukan pengganti pengujian nyata.** Skill memberi checklist dan fallback reduced-motion, tetapi tetap perlu browser, lint, build, dan tes dari repo yang sebenarnya.
- **Tidak membawa tool sendiri.** Tidak ada test runner, linter, atau renderer bawaan; kualitas bergantung pada perintah yang sudah ada di proyek.
- **Bahasa campuran.** Instruksi utama berbahasa Inggris dengan beberapa frasa Indonesia ("konsep thema...", "anti-berantakan", "anti-gradasi murahan"); tim yang hanya memakai bahasa lain mungkin perlu menerjemahkan.
- **Dukungan lintas agent tidak seragam.** Agent yang tidak mendukung SKILL.md hanya akan melihat `AGENTS.md`; pengenalan penuh tetap bergantung pada kemampuan tool masing-masing.
- **Perlu restart agent.** Skill dimuat saat startup; setelah instalasi atau pembaruan, agent harus di-restart.

## Instalasi untuk semua orang

### Cara cepat

```bash
git clone https://github.com/zyraaatod/fullstack-web-building.git
cd fullstack-web-building
./install.sh
```

Script menyalin skill ke lokasi yang dikenali oleh opencode, Claude Code, Codex, dan folder eksternal `~/.agents/skills`. Jika folder sudah ada, script melewatinya; gunakan `./install.sh --force` untuk menimpa. Restart agent setelah instalasi.

### Manual per agent

| Agent | Lokasi skill global |
|---|---|
| opencode | `~/.config/opencode/skill/anti-slop-web-design/` |
| Claude Code | `~/.claude/skills/anti-slop-web-design/` |
| Codex / agent OpenAI | `~/.codex/skills/anti-slop-web-design/` |
| External skills (auto-loaded) | `~/.agents/skills/anti-slop-web-design/` |
| Agent lain dengan Agent Skills | `~/.<nama-agent>/skills/anti-slop-web-design/` |

Contoh:

```bash
mkdir -p ~/.config/opencode/skill
git clone https://github.com/zyraaatod/fullstack-web-building.git /tmp/fullstack-web-building
cp -R /tmp/fullstack-web-building/skills/anti-slop-web-design ~/.config/opencode/skill/
```

### Project-local

Salin folder `skills/anti-slop-web-design/` ke dalam project:

- opencode: `.opencode/skill/anti-slop-web-design/` atau daftarkan folder induknya lewat `skills.paths` di `opencode.json`
- Claude Code: `.claude/skills/anti-slop-web-design/`
- Agent lain: ikuti konvensi folder skill masing-masing

Agent yang membaca `AGENTS.md` juga akan menemukan petunjuk pemakaian jika repo ini di-clone ke dalam project.

## Verifikasi instalasi

Tanyakan pada agent: "Use anti-slop-web-design to build my landing page." Skill aktif jika agent:

1. bertanya "konsep thema apa yang akan di gunakan?" sebelum merancang;
2. memeriksa atau membuat `.deslop/taste.md`;
3. menyebut anti-berantakan, anti-gradasi murahan, dan quality gates saat review.

## Pemakaian singkat

1. Jawab pertanyaan tema dan intake; boleh delegasi dengan "you decide" jika ingin agent yang memilih.
2. Biarkan agent menulis brief ringkas dan token desain sebelum kode.
3. Koreksi pilihan visual; agent akan mencatatnya di Taste profile.
4. Minta agent menjalankan lint/typecheck/build dan audit render di 360/768/1440 px.

## Atribusi

Pola Taste profile (choices, rejections, exceptions, screen roles) diadaptasi dari skill **deslop** karya [Guto](https://byguto.com) / [@henrik404](https://x.com/henrik404). Terima kasih atas pendekatan "ask before deciding" dan "show, don't describe".

## Lisensi

MIT. Lihat [LICENSE](LICENSE).
