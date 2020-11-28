$xmlWriter = New-Object System.XMl.XmlTextWriter('_Sidebar.md',$Null)
$xmlWriter.Formatting = 'Indented'
$xmlWriter.Indentation = 3
$XmlWriter.IndentChar = ' '

$root = (Get-Location).ToString()
$allFiles = Get-ChildItem -Filter *.md -Recurse

function AddLink {
    param ([string] $text, [string] $href)

    $xmlWriter.WriteStartElement('a')
    $xmlWriter.WriteAttributeString('href', 'https://github.com/rikard-engstrom/iot-lab/wiki'+$href.Replace('\','/'))
    $xmlWriter.WriteString($text)
    $xmlWriter.WriteEndElement()    
}

function AddFolder {
    param ([string] $folder)

    $local:folderName = (Get-Item $folder).Name

    $local:childItems = $allFiles.Directory | Where-Object { $_.Parent.FullName -Eq $folder }
    $local:childFolders = $childItems.FullName | Get-Unique

    $xmlWriter.WriteStartElement('ul')

    foreach($f in $local:childFolders)
    {
        $local:directory = Get-Item $f
        $local:relativePath = $f.Substring($root.Length)
        $xmlWriter.WriteStartElement("li")
        AddLink -text $local:directory.Name -href $local:relativePath
        AddFolder -folder $f
        $xmlWriter.WriteEndElement()
    }
    
    foreach($f in $allFiles | Where-Object { $_.Directory.FullName -Eq $folder }) {
        if ($f.Name.Substring(0,1) -Eq '_') { Continue }
        if ($f.Name -Eq "$local:folderName.md") { Continue }       

        $local:name = $f.Name.Substring(0, $f.Name.Length -3)

        if ($local:name -Like '*-‐-*') {
            $local:name = $local:name.Substring($local:name.IndexOf('-‐-') + 3)
        }

        $xmlWriter.WriteStartElement("li")
        
        $local:href = $local:name
        if ($local:name -Eq 'Home') { $local:href='' }

        AddLink -text $local:name -href "/$($local:href)"
        $xmlWriter.WriteEndElement()
    }

    $xmlWriter.WriteEndElement()
}

AddFolder -folder (Get-Location).ToString()
$xmlWriter.Flush()
$xmlWriter.Close()