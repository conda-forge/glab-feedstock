@echo on

set GOPATH=%SRC_DIR%

cd src/gitlab.com/gitlab-org/cli

go build ^
    -ldflags "-X main.version=%PKG_VERSION% -X main.debugMode=false -w -s" ^
    -o "%PREFIX%\bin\glab.exe" ^
    .\cmd\glab ^
    || exit 2

go-licenses save .\cmd\glab --save_path "%SRC_DIR%\license-files" ^
    --ignore=archive/zip ^
    --ignore=bufio ^
    --ignore=bytes ^
    --ignore=cmp ^
    --ignore=compress/flate ^
    --ignore=compress/gzip ^
    --ignore=compress/zlib ^
    --ignore=container/heap ^
    --ignore=container/list ^
    --ignore=context ^
    --ignore=crypto ^
    --ignore=crypto/aes ^
    --ignore=crypto/cipher ^
    --ignore=crypto/des ^
    --ignore=crypto/dsa ^
    --ignore=crypto/ecdsa ^
    --ignore=crypto/ed25519 ^
    --ignore=crypto/elliptic ^
    --ignore=crypto/hmac ^
    --ignore=crypto/internal/randutil ^
    --ignore=crypto/internal/subtle ^
    --ignore=crypto/md5 ^
    --ignore=crypto/rand ^
    --ignore=crypto/rc4 ^
    --ignore=crypto/rsa ^
    --ignore=crypto/sha1 ^
    --ignore=crypto/sha256 ^
    --ignore=crypto/sha512 ^
    --ignore=crypto/subtle ^
    --ignore=crypto/tls ^
    --ignore=crypto/x509 ^
    --ignore=database/sql/driver ^
    --ignore=embed ^
    --ignore=encoding ^
    --ignore=encoding/base64 ^
    --ignore=encoding/binary ^
    --ignore=encoding/csv ^
    --ignore=encoding/hex ^
    --ignore=encoding/json ^
    --ignore=encoding/pem ^
    --ignore=errors ^
    --ignore=flag ^
    --ignore=fmt ^
    --ignore=github.com/alecthomas/chroma/v2 ^
    --ignore=github.com/dop251/goja ^
    --ignore=github.com/golang/freetype/raster ^
    --ignore=github.com/golang/freetype/truetype ^
    --ignore=github.com/mattn/go-localereader ^
    --ignore=github.com/modern-go/reflect2 ^
    --ignore=go/ast ^
    --ignore=go/build/constraint ^
    --ignore=go/doc ^
    --ignore=go/internal/typeparams ^
    --ignore=go/parser ^
    --ignore=go/scanner ^
    --ignore=go/token ^
    --ignore=golang.org/x/crypto/sha3 ^
    --ignore=golang.org/x/sys/cpu ^
    --ignore=hash ^
    --ignore=html ^
    --ignore=html/template ^
    --ignore=image ^
    --ignore=image/color ^
    --ignore=internal/abi ^
    --ignore=internal/asan ^
    --ignore=internal/bisect ^
    --ignore=internal/bytealg ^
    --ignore=internal/byteorder ^
    --ignore=internal/chacha8rand ^
    --ignore=internal/concurrent ^
    --ignore=internal/coverage/rtcov ^
    --ignore=internal/cpu ^
    --ignore=internal/filepathlite ^
    --ignore=internal/fmtsort ^
    --ignore=internal/goarch ^
    --ignore=internal/godebug ^
    --ignore=internal/goexperiment ^
    --ignore=internal/goos ^
    --ignore=internal/intern ^
    --ignore=internal/itoa ^
    --ignore=internal/lazyregexp ^
    --ignore=internal/msan ^
    --ignore=internal/nettrace ^
    --ignore=internal/oserror ^
    --ignore=internal/poll ^
    --ignore=internal/profilerecord ^
    --ignore=internal/race ^
    --ignore=internal/reflectlite ^
    --ignore=internal/runtime/atomic ^
    --ignore=internal/runtime/exithook ^
    --ignore=internal/runtime/maps ^
    --ignore=internal/runtime/math ^
    --ignore=internal/runtime/sys ^
    --ignore=internal/safefilepath ^
    --ignore=internal/singleflight ^
    --ignore=internal/stringslite ^
    --ignore=internal/sync ^
    --ignore=internal/syscall/execenv ^
    --ignore=internal/syscall/windows ^
    --ignore=internal/syscall/windows/registry ^
    --ignore=internal/syscall/windows/sysdll ^
    --ignore=internal/sysinfo ^
    --ignore=internal/testlog ^
    --ignore=internal/unsafeheader ^
    --ignore=internal/weak ^
    --ignore=io ^
    --ignore=io/ioutil ^
    --ignore=iter ^
    --ignore=log ^
    --ignore=maps ^
    --ignore=math ^
    --ignore=math/big ^
    --ignore=math/rand ^
    --ignore=mime ^
    --ignore=mime/multipart ^
    --ignore=net ^
    --ignore=net/http ^
    --ignore=net/url ^
    --ignore=os ^
    --ignore=os/exec ^
    --ignore=path ^
    --ignore=path/filepath ^
    --ignore=reflect ^
    --ignore=regexp ^
    --ignore=runtime ^
    --ignore=runtime/debug ^
    --ignore=slice ^
    --ignore=sort ^
    --ignore=strconv ^
    --ignore=strings ^
    --ignore=sync ^
    --ignore=sync/atomic ^
    --ignore=syscall ^
    --ignore=testing ^
    --ignore=text/tabwriter ^
    --ignore=text/template ^
    --ignore=time ^
    --ignore=unicode ^
    --ignore=unicode/utf16 ^
    --ignore=unicode/utf8 ^
    --ignore=unique ^
    --ignore=vendor/golang.org/x/crypto/chacha20 ^
    --ignore=vendor/golang.org/x/crypto/chacha20poly1305 ^
    --ignore=vendor/golang.org/x/crypto/cryptobyte ^
    --ignore=vendor/golang.org/x/crypto/cryptobyte/asn1 ^
    --ignore=vendor/golang.org/x/crypto/curve25519 ^
    --ignore=vendor/golang.org/x/crypto/hkdf ^
    --ignore=vendor/golang.org/x/crypto/internal/alias ^
    --ignore=vendor/golang.org/x/crypto/internal/poly1305 ^
    --ignore=vendor/golang.org/x/crypto/internal/subtle ^
    --ignore=vendor/golang.org/x/crypto/sha3 ^
    --ignore=vendor/golang.org/x/net/dns/dnsmessage ^
    --ignore=vendor/golang.org/x/net/http/httpguts ^
    --ignore=vendor/golang.org/x/net/http/httpproxy ^
    --ignore=vendor/golang.org/x/net/http2/hpack ^
    --ignore=vendor/golang.org/x/net/idna ^
    --ignore=vendor/golang.org/x/sys/cpu ^
    --ignore=vendor/golang.org/x/text/secure/bidirule ^
    --ignore=vendor/golang.org/x/text/transform ^
    --ignore=vendor/golang.org/x/text/unicode/bidi ^
    --ignore=vendor/golang.org/x/text/unicode/norm ^
    --ignore=weak ^
    || exit 3

:: clean up long paths
pushd "%SRC_DIR%\license-files"                                             || exit 4
    pushd "github.com\d2lang"                                               || exit 5
        md d2_                                                              || exit 6
        copy "d2\LICENSE.txt"               "d2_\LICENSE.txt"               || exit 7
        copy "d2\THIRD_PARTY_NOTICES.txt"   "d2_\THIRD_PARTY_NOTICES.txt"   || exit 8
        rd d2                                                               || exit 9
        move d2_ d2                                                         || exit 10
    popd
popd

set "GLAB_CONFIG_DIR=%SRC_DIR%\glab-config"

md "%SRC_DIR%\glab-config"

md "%PREFIX%\share\bash-completion\completions"
"%PREFIX%\bin\%PKG_NAME%" completion -s bash > "%PREFIX%\share\bash-completion\completions\glab"

md "%PREFIX%\share\fish\vendor_completions.d"
"%PREFIX%\bin\%PKG_NAME%" completion -s fish > "%PREFIX%\share\fish\vendor_completions.d\glab.fish"

md "%PREFIX%\share\zsh\site-functions"
"%PREFIX%\bin\%PKG_NAME%" completion -s zsh > "%PREFIX%\share\zsh\site-functions\_glab"
