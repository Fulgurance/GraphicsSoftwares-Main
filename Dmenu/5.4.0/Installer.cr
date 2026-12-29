class Target < ISM::Software
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "PREFIX=/usr                                                    \
                                DESTDIR=#{stagedPath}   \
                                clean install",
                    path:   inSourceBuildPath)
    end

end
