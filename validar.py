import vtk as v,glob,os
for f in sorted(glob.glob('STL/*.stl')):
 r=v.vtkSTLReader();r.SetFileName(f);r.Update()
 m=r.GetOutput();e=v.vtkFeatureEdges();e.SetInputData(m);e.FeatureEdgesOff();e.ManifoldEdgesOff();e.Update()
 c=v.vtkPolyDataConnectivityFilter();c.SetInputData(m);c.SetExtractionModeToAllRegions();c.Update()
 a=m.GetBounds()
 print(f,*[round(a[i+1]-a[i],2) for i in [0,2,4]],e.GetOutput().GetNumberOfCells(),c.GetNumberOfExtractedRegions())
 assert not e.GetOutput().GetNumberOfCells() and c.GetNumberOfExtractedRegions()==1
 t=v.vtkTransform();t.Translate(-a[0],-a[2],-a[4]);q=v.vtkTransformPolyDataFilter();q.SetTransform(t);q.SetInputData(m);q.Update()
 w=v.vtkSTLWriter();w.SetFileTypeToBinary();w.SetInputConnection(q.GetOutputPort());w.SetFileName(f+'.tmp');assert w.Write();os.replace(f+'.tmp',f)
