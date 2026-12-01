# Legacy Python Resume Builder

The original YAML-to-DOCX generator and Tkinter desktop interface. This project
runs independently of the [Tauri app](../tauri/README.md). Its source files,
sample resumes, style configuration, and dependencies all live in this folder.

The included English and Chinese resumes are fictional examples.

## Run the desktop UI

From the repository root, using Python 3.11 or newer with Tkinter:

```powershell
cd legacy-python
python -m pip install -r requirements.txt
python resume_builder_ui.py
```

Edit `resume_en.yaml`, `resume_zh.yaml`, and `style_config.yaml`, then choose
**Generate Both**, **English Only**, or **Chinese Only** in the UI. Generated
documents and diagnostic logs are saved alongside these files.

## Generate from the command line

Run from this folder:

```powershell
python generate_resume.py --input resume_en.yaml --config style_config.yaml --lang en --output resume_en.docx
python generate_resume.py --input resume_zh.yaml --config style_config.yaml --lang zh --output resume_zh.docx
```

The legacy generator accepts YAML. See [style-guide.md](style-guide.md) for the
reference layout and typography.

For PDF export with Microsoft Word installed:

```powershell
.\export_pdf_word.ps1 -Both
```

## Build the Windows executable

```powershell
python -m pip install -r requirements-build.txt
.\build_exe.ps1
```

The build writes `ResumeBuilder.exe` into this folder. The build script also
works when invoked as `.\legacy-python\build_exe.ps1` from the repository root.
The executable includes Python and the document libraries. Keep `resume_en.yaml`,
`resume_zh.yaml`, and `style_config.yaml` beside it; it reads and writes files in
its own folder.

Generated documents, logs, and build artifacts are ignored by Git. Keep real
resume data outside the repository or in the repository's ignored `private/`
folder; the committed samples must remain fictional.
