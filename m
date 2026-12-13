Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAC9606A32D
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 14:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vWquiUsU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvXNcem4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0IMbtTox35B/QyURJz4Cf4SkyfMmaOZLklW8OY62HlA=; b=vWquiUsUpuOumt
	QKdwPvCtRvWYqwhvqmFVBJcPwqSlesZKe/L13w6rweMPZFS/0iyiT52+9My/bgFKO1hhrXbJf7XhR
	nbEPVAr1BYOA11ko9FEwSNICri4Zs8/qLD2Mw/sZDlboNBSMBOYKj6/IsS73BIl9bFDrIosiqZowY
	qDKvxXlxC+lL3QS/HS+KPZVXFrrH+s0ZTAdpLz303zYlt72JOmWPKhCteCRkVCU5XZaHjUj9Q0PSN
	T3SZd1KHwWnwrSTi1Sje/3yo9VmJ7w8DyPNmThPSptLDO1xBis+j21JaHhJdqohIal+Ir95MeGV5g
	QxSpZTTRK6ZK85ZVxIHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckW8-000000056gV-2TE1;
	Sun, 13 Dec 2026 14:25:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckW7-000000056fk-2DXD;
	Sun, 13 Dec 2026 14:25:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9BAC8434E7;
	Sun, 13 Dec 2026 14:25:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67B481F01563;
	Sun, 13 Dec 2026 14:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171934;
	bh=0IMbtTox35B/QyURJz4Cf4SkyfMmaOZLklW8OY62HlA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=kvXNcem4XHCJlhRxqXDlRkZDm1UCEij/lEV/9v/GH6Pd6fvZJZ41QP14VWOwh3ELX
	 7MEzAphbRl6qWt3NPlLuIZSd1E97xbTSsAiy8uwPX1QZpi2eVAMOviXY4dBCRledRQ
	 W9uY4EcktKNGb+jvCGYoAzOcGAAT+gH7OcNkDsSbiqEIGg7SCcfhZvC91OrJX0yp4T
	 p3XjZFkP+K7fFgA/Cg/Q7xI/jqESouR+rSrPXCtHyVYbIN9KW4EES7icB5B7d5ftfm
	 hbEz6EjvLIWv3Hmxx1NUVie4+C2AHN1CMtvCjGQZRTrXdiGczkJZdeyiOwzfT2sRTh
	 vdp7XLPf77psg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v9 07/11] powerpc: kexec_file: Use the common segment
 helpers
From: Mike Rapoport <rppt@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
 chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com, 
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, 
 ritesh.list@gmail.com, sshegde@linux.ibm.com, pjw@kernel.org, 
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, tglx@kernel.org, 
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
 robh@kernel.org, saravanak@kernel.org, akpm@linux-foundation.org, 
 baoquan.he@linux.dev, rppt@kernel.org, pasha.tatashin@soleen.com, 
 pratyush@kernel.org, ben@cressey.dev, leitao@debian.org, 
 mpilaniy@redhat.com, yeoreum.yun@arm.com, coiby.xu@gmail.com, 
 Yeking@Red54.com, prudo@redhat.com, bradley.morgan@linux.dev, 
 sourabhjain@linux.ibm.com, blum@kernel.org, hbathini@linux.ibm.com, 
 qirui.001@bytedance.com, hui.wang@canonical.com, sohammetha01@gmail.com, 
 guoren@kernel.org, gaohan@iscas.ac.cn, ionut.nechita@windriver.com, 
 vishal.l.verma@intel.com, seanjc@google.com, ardb@kernel.org, arnd@arndb.de, 
 tzimmermann@suse.de, kas@kernel.org, rick.p.edgecombe@intel.com, 
 mhklinux@outlook.com, piliu@redhat.com, shradhagupta@linux.microsoft.com, 
 thuth@redhat.com, ebiggers@kernel.org, me@linux.beauty, 
 mclapinski@google.com, graf@amazon.com, tangyouling@kylinos.cn, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, kexec@lists.infradead.org
In-Reply-To: <20261127100925.3019877-8-ruanjinjie@huawei.com>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-8-ruanjinjie@huawei.com>
Date: Sun, 13 Dec 2026 16:24:44 +0200
Message-Id: <179717188471.3624414.7555114513021755089.b4-review@b4>
X-Mailer: b4 0.16.1-dev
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

Hi Jinjie,

> load_elfcorehdr_segment() builds the elf core header from the powerpc
> crash memory ranges and places it as a segment.  The header needs
> powerpc specific post processing, so keep building it here, but use
> kexec_add_elf_core_header() to place it.
> 
> elf64_load() also loads the initrd by hand, use kexec_add_initrd()
> for it.
> 
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: Christophe Leroy <chleroy@kernel.org>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  arch/powerpc/kexec/elf_64.c       |  9 ++-------
>  arch/powerpc/kexec/file_load_64.c | 14 ++++----------
>  2 files changed, 6 insertions(+), 17 deletions(-)
>
> diff --git a/arch/powerpc/kexec/elf_64.c b/arch/powerpc/kexec/elf_64.c
> index d9a466cd602e9..1ef4444946411 100644
> --- a/arch/powerpc/kexec/elf_64.c
> +++ b/arch/powerpc/kexec/elf_64.c
> @@ -96,18 +96,13 @@ static void *elf64_load(struct kimage *image, char *kernel_buf,
>  
>  	kexec_dprintk("Command line: %s", cmdline ? cmdline : "");
>  
> -	if (initrd != NULL) {
> -		kbuf.buffer = initrd;
> -		kbuf.bufsz = kbuf.memsz = initrd_len;
> +	if (initrd) {
>  		kbuf.buf_align = PAGE_SIZE;
>  		kbuf.top_down = false;
> -		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> -		ret = kexec_add_buffer(&kbuf);
> +		ret = kexec_add_initrd(image, &kbuf);
>  		if (ret)
>  			goto out;
>  		initrd_load_addr = kbuf.mem;
> -
> -		kexec_dprintk("Loaded initrd at 0x%lx\n", initrd_load_addr);
>  	}
>  
>  	ret = get_reserved_memory_ranges(&rmem);
> diff --git a/arch/powerpc/kexec/file_load_64.c b/arch/powerpc/kexec/file_load_64.c
> index 0cf03cee35a7e..77652db7d1caa 100644
> --- a/arch/powerpc/kexec/file_load_64.c
> +++ b/arch/powerpc/kexec/file_load_64.c
> @@ -416,9 +416,8 @@ static int load_elfcorehdr_segment(struct kimage *image, struct kexec_buf *kbuf)
>  	/* Fix the offset for backup region in the ELF header */
>  	sync_backup_region_phdr(image, headers, false);
>  
> -	kbuf->buffer = headers;
> -	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
> -	kbuf->bufsz = headers_sz;
> +	image->elf_headers = headers;
> +	image->elf_headers_sz = headers_sz;
>  
>  	/*
>  	 * Account for extra space required to accommodate additional memory
> @@ -427,13 +426,9 @@ static int load_elfcorehdr_segment(struct kimage *image, struct kexec_buf *kbuf)
>  	kbuf->memsz = headers_sz + kdump_extra_elfcorehdr_size(cmem);
>  	kbuf->top_down = false;
>  
> -	ret = kexec_add_buffer(kbuf);
> -	if (ret) {
> -		vfree(headers);
> +	ret = kexec_add_elf_core_header(image, kbuf);
> +	if (ret)
>  		goto out;
> -	}
> -
> -	image->elf_load_addr = kbuf->mem;
>  
>  	/*
>  	 * If CONFIG_CRASH_HOTPLUG is enabled, the elfcorehdr kexec segment
> @@ -442,7 +437,6 @@ static int load_elfcorehdr_segment(struct kimage *image, struct kexec_buf *kbuf)
>  	 * memory in the FDT prepared for kdump.
>  	 */
>  	image->elf_headers_sz = kbuf->memsz;

kexec_add_elf_core_header() already sets elf_headers_sz to kbuf->memsz
when it is larger, so this assignment is redundant now.

The helper also sets elfcorehdr_index on powerpc with CRASH_HOTPLUG and
MEMORY_HOTPLUG, where it used to be found by the ELFMAG scan in
crash_handle_hotplug_event(). That also excludes the segment from the
purgatory digest. It's harmless since powerpc purgatory does not verify
the digest, but it's a behaviour change that should be spelled out (or
avoided if the index assignment stays in arch code as suggested on
patch 2).

-- 
Sincerely yours,
Mike.


