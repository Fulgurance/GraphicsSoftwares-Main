class Target < ISM::Software
    
    def prepareInstallation
        super

        makeSource( arguments:  "PREFIX=/usr                                                    \
                                DESTDIR=#{builtSoftwareDirectoryPath}#{rootPath}   \
                                clean install",
                    path:   buildDirectoryPath)
    end

end
