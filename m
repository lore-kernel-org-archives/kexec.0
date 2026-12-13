Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A9560A261E
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 18:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qZT+ciE9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=catZP3dY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kuzDqXleyB07Cl/7Mfoi1bXB4wGIsEaDpqB+kn6xS80=; b=qZT+ciE9aPHcu9
	YthT1Nrzy1RP0GF2ipunJ7YYaUsoMK6M/l/7qyUjjU7xy55SuSxJ4P+gKQdTKIBYKSgfrzxILdXX7
	GCm3n0hP79321HVllkpvUFCpibK4Q2BGp5fOLLYRXSoKaVwrXsIOShzWktpA+Lb/7hFueT+sXHumW
	jvf3MIGcZyhqQC7D55MmbMu2SHWfLUqt7g2a4t5uA8shobE2qrv/I72kKwgpOmMkKEu/d3B7jJyXV
	qs+tmGDsprQZuBhwQBX6/qjxAptlt7lJUj65dYw4uCgDvPjuIcLf6HspIgs0Y8uj7wviup84ZkiN0
	988hzcGb5HTQIIJEyq2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzs-00000005W00-1Ytw;
	Sun, 13 Dec 2026 18:08:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzc-00000005Vgh-40Zz;
	Sun, 13 Dec 2026 18:08:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AF36D42A4F;
	Sun, 13 Dec 2026 18:08:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03CDC1F0156D;
	Sun, 13 Dec 2026 18:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185296;
	bh=kuzDqXleyB07Cl/7Mfoi1bXB4wGIsEaDpqB+kn6xS80=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=catZP3dY/BwIQgH7zI494GOj9M0dNZGVbeFszaNKlAwhpwFFTkA38ha6bBWvz2hUK
	 +/M+qzBNzucIDbTLE+IjsL1s26jIn83zqMcZajjWfkXEjk7oUO1D6yzUN3+e23En3d
	 oOn4AjWmgvELhBo9GeOAtmN9rIB2e1WGVXkUwyM544AtWPgAGkdXDa9YKFz3geDYfe
	 rqgXwmaO+HU9tSwjVB3WTaxdki8bmN1PtLlEnu0KnI6OaZM9FB4QH/JothwRaazdvj
	 mBtJR4pFgqDkf6VgO0XAT2CTI5JhlpTjNTe16Debm2YGlePBTBMHxDzyoklDiLXkY3
	 ccqLC32zYArdg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 05/18] selftests/liveupdate: Build vmtest.sh's binaries
 with the Makefile
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261202003955.3607156-6-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-6-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527474.320979.3099810330618533089.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2020; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=e05z6xsBVZBPo3FjGG46tmIQhC0ZHjmBKLveG18LwWw=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt7/ZrmMjmKcSEMJIPC+MpakFOQ487jYbRTeq
 zlOucIeLP+JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7e/wAKCRC7dyhM23N6
 3sMlD/96xCL7ZSWUV6B1SO2B5DL1yplnRai90LovFsdynjG+7tAZ4injiZWzS55abIFzp7l7S4M
 t/PWMhh2HUH3GpCm4tM95BD+t1TLa7wPUxtbt43pIWKNeepErMO8Vy8Qgm6m3BzCPf13S+/zl+v
 6ipw+fAs+wJ3HNZhCgvfO6o0J6YSU7DjKN1gaGcasnTD5ZbRu2xRMrfgYhE7aDXSZvu4eRxsntf
 p3W5lzQ112bQ3suQ0guOZHpdi5nfqoJUjF30lLReiCAd6zwP8ZvMvWPxU7K62Ur38HXi4RKEXWu
 ITF6Wd1PFcNyT2f7Doi56hrP53I4wgt9Imyhw5lz41EAdiEMTry2UWLEiVzzPbsDwW6dycrNSnT
 ab+VyL9GEVSIGPPGT8KkcE0jCJQiCgJd7C8HJ3O5PILggfmLSjgFVID6g5W2L9xmimnQjW/V3Zn
 5p0ZTL4MFTUEyPdD1WW1PqKGPFOFoahPKBFqgEQ8XHx8w6w+mRicmlWixDjOya8aA+vUEoQawD3
 kvqqiWUM3wMdECofH/5qYhBFD9CXhdZszmAJFHwJ8/Tz5MxiJWCEw08XbqkoFaTxz+fFIDmCyKd
 xObY8Yswev9c95qp+Q/co1mxvtcWKME03jeblxFF8eQyBqiyGyTMHfpvZT0My1aaU83Ts0omDH/
 UU3J5VcRN2WX3hA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Build the test binary and the init process for vmtest.sh's initrds with
> the liveupdate selftests Makefile in NOLIBC=1 mode, rather than with
> separate compiler invocations in vmtest.sh. The build output goes into
> the workspace.
> 
> This leaves a single description of how the tests are built, so that
> any test added to the Makefile can also be run with vmtest.sh,
> including tests built from multiple source files.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  tools/testing/selftests/liveupdate/vmtest.sh | 32 ++++++++------------
>  1 file changed, 13 insertions(+), 19 deletions(-)
>
> diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
> index 6cbee44cd27e..b24a8bb774ca 100755
> --- a/tools/testing/selftests/liveupdate/vmtest.sh
> +++ b/tools/testing/selftests/liveupdate/vmtest.sh
> @@ -139,29 +139,23 @@ function mkinitrd() {
>  	local build_dir=$1
>  	local kernel_path=$2
>  	local test_name=$3
> +	local make_cmd=$4
> +	local output="$workspace_dir/build"
> +	local init="$output/init"
> +	local test_binary="$output/$test_name"
>  
> -	# Compile the test binary and the init process
> -	"$CROSS_COMPILE"gcc -static -O2 -nostdinc -nostdlib \
> -		-I "$headers_dir/include" \
> -		-I "$kernel_dir/tools/include/nolibc" \
> -		-I "$test_dir/lib/include" \
> -		-o "$workspace_dir/test_binary" \
> -		"$test_dir/$test_name.c" "$test_dir/lib/lu_utils.c"
> -
> -	"$CROSS_COMPILE"gcc -s -static -Os -nostdinc -nostdlib		\
> -			-fno-asynchronous-unwind-tables -fno-ident	\
> -			-fno-stack-protector				\
> -			-I "$headers_dir/include"			\
> -			-I "$kernel_dir/tools/include/nolibc"		\
> -			-o "$workspace_dir/init" "$test_dir/init.c"
> +	# Build the test binary and the init process

Don't we need 'rm -rf "$output"' not to break re-use of the same 
directories for different architectures:

./vmtest.sh -w /tmp/ws -k -t x86_64
./vmtest.sh -w /tmp/ws -k -t aarch64

-- 
Pasha


