import subprocess,sys
from pathlib import Path
root=Path(__file__).resolve().parents[1]
if len(sys.argv)!=2 or not Path(sys.argv[1]).is_file(): raise SystemExit('Usage: python src/pipeline.py /path/to/archive.zip')
for script,args in [('analyze.py',[str(Path(sys.argv[1]).resolve())]),('warehouse.py',[]),('questions.py',[]),('advanced_questions.py',[]),('run_advanced_techniques.py',[]),('enterprise.py',[])]:
    subprocess.run([sys.executable,str(root/'src'/script),*args],cwd=root,check=True)
