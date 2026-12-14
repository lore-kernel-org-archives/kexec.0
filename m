Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D974606A32F
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 08:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c6EZBI5x;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=TD7nGwyb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=N+DhgHfOesSmIm9/PgpP8uLXGQJhEM2ebbEppajIxq4=; b=c6EZBI5xOzJsYl
	YUSGCQcXWCjYSkpJ0ZKS4Hxu3yZCpWhajkjQmRxbqPfdW2hfxSlCNHl5flbk6CAX03snN2DQ3D1HL
	THJtZqTCZA3VE2UgI1ahV7Ey/i9rL6WGiWms4moWZ8sZLRnxh6fmoc1pZqn0p6DbUOre3B8pCiDTJ
	wmwTHsYVVpzm1lUgxtP2oeeRI1e5pR/9kWmIXl5SaXyBSt+Wfg+V99yPhvxoLLrV5rW+bH1mC5UgE
	oaUghj8OS4ptMCTVu4D0XTUilsOlH0IGK1vPi/I169hQWoFA0xcp37gpNM91Kj98X/bI31K6ToOwA
	kkFd3A34oJB8AgVxJewg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd12q-00000006c5R-0pEV;
	Mon, 14 Dec 2026 08:04:28 +0000
Received: from canpmsgout12.his.huawei.com ([113.46.200.227])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd12o-00000006c3W-03dM;
	Mon, 14 Dec 2026 08:04:27 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=N+DhgHfOesSmIm9/PgpP8uLXGQJhEM2ebbEppajIxq4=;
	b=TD7nGwyb67S5nyCS8zq2o7sngmJdf0AmsV7Ivith1uwL3f2McHjcxq7xTXO/0jHdDS56eTzep
	Hb/zmB9fCBbHhkeLFRSDME79NYJGDGKz0KJizDyNvP/HvOagifYRenVsPaIMxdwhNpbI4wNlDQ1
	nayBSFlIPGrsG0PyBEvoMek=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jnt2M6dN3znTVP;
	Mon, 14 Dec 2026 16:02:35 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id CD1974057A;
	Mon, 14 Dec 2026 16:04:16 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 16:04:14 +0800
Message-ID: <4a6433b6-b0bf-4d3a-9b97-93c4d14a3732@huawei.com>
Date: Mon, 14 Dec 2026 16:04:14 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 05/11] riscv: kexec_file: Load the extra segments with
 common helpers
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<chenhuacai@kernel.org>, <kernel@xen0n.name>, <maddy@linux.ibm.com>,
	<mpe@ellerman.id.au>, <npiggin@gmail.com>, <chleroy@kernel.org>,
	<ritesh.list@gmail.com>, <sshegde@linux.ibm.com>, <pjw@kernel.org>,
	<palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, <alex@ghiti.fr>,
	<tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <hpa@zytor.com>, <robh@kernel.org>,
	<saravanak@kernel.org>, <akpm@linux-foundation.org>, <baoquan.he@linux.dev>,
	<rppt@kernel.org>, <pasha.tatashin@soleen.com>, <pratyush@kernel.org>,
	<ben@cressey.dev>, <leitao@debian.org>, <mpilaniy@redhat.com>,
	<yeoreum.yun@arm.com>, <coiby.xu@gmail.com>, <Yeking@Red54.com>,
	<prudo@redhat.com>, <bradley.morgan@linux.dev>, <sourabhjain@linux.ibm.com>,
	<blum@kernel.org>, <hbathini@linux.ibm.com>, <qirui.001@bytedance.com>,
	<hui.wang@canonical.com>, <sohammetha01@gmail.com>, <guoren@kernel.org>,
	<gaohan@iscas.ac.cn>, <ionut.nechita@windriver.com>,
	<vishal.l.verma@intel.com>, <seanjc@google.com>, <ardb@kernel.org>,
	<arnd@arndb.de>, <tzimmermann@suse.de>, <kas@kernel.org>,
	<rick.p.edgecombe@intel.com>, <mhklinux@outlook.com>, <piliu@redhat.com>,
	<shradhagupta@linux.microsoft.com>, <thuth@redhat.com>,
	<ebiggers@kernel.org>, <me@linux.beauty>, <mclapinski@google.com>,
	<graf@amazon.com>, <tangyouling@kylinos.cn>, <x86@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <loongarch@lists.linux.dev>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-riscv@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<kexec@lists.infradead.org>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-6-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261127100925.3019877-6-ruanjinjie@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_000426_361708_872BE3F1 
X-CRM114-Status: GOOD (  18.86  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Paul, Guo Ren,

Do you agree with this rework? As Mike pointed out, your acked-by and
reviewed-by are very much needed.

Thanks,
Jinjie

在 2026/11/27 18:09, Jinjie Ruan 写道:
> Use the common segment helpers to load the elf core header, the initrd
> and the DTB instead of open coding them.  The initrd and the command line
> come from the image.
> 
> Cc: Palmer Dabbelt <palmer@rivosinc.com>
> Cc: Alexandre Ghiti <alexghiti@rivosinc.com>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  arch/riscv/include/asm/kexec.h         |  4 +-
>  arch/riscv/kernel/kexec_elf.c          |  3 +-
>  arch/riscv/kernel/kexec_image.c        |  3 +-
>  arch/riscv/kernel/machine_kexec_file.c | 79 +++++++-------------------
>  4 files changed, 24 insertions(+), 65 deletions(-)
> 
> diff --git a/arch/riscv/include/asm/kexec.h b/arch/riscv/include/asm/kexec.h
> index e218835eb10c..34da4d0e2cdc 100644
> --- a/arch/riscv/include/asm/kexec.h
> +++ b/arch/riscv/include/asm/kexec.h
> @@ -70,9 +70,7 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image);
>  #define arch_kimage_file_post_load_cleanup arch_kimage_file_post_load_cleanup
>  
>  int load_extra_segments(struct kimage *image, unsigned long kernel_start,
> -			unsigned long kernel_len, char *initrd,
> -			unsigned long initrd_len, char *cmdline,
> -			unsigned long cmdline_len);
> +			unsigned long kernel_len);
>  #endif
>  
>  #ifdef CONFIG_CRASH_HOTPLUG
> diff --git a/arch/riscv/kernel/kexec_elf.c b/arch/riscv/kernel/kexec_elf.c
> index ca5abbad59e5..2071a22b846c 100644
> --- a/arch/riscv/kernel/kexec_elf.c
> +++ b/arch/riscv/kernel/kexec_elf.c
> @@ -126,8 +126,7 @@ static void *elf_kexec_load(struct kimage *image, char *kernel_buf,
>  	if (ret)
>  		goto out;
>  
> -	ret = load_extra_segments(image, image->start, kernel_len,
> -				  initrd, initrd_len, cmdline, cmdline_len);
> +	ret = load_extra_segments(image, image->start, kernel_len);
>  out:
>  	kexec_free_elf_info(&elf_info);
>  	return ret ? ERR_PTR(ret) : NULL;
> diff --git a/arch/riscv/kernel/kexec_image.c b/arch/riscv/kernel/kexec_image.c
> index 963a25f5b55b..010a84085cf8 100644
> --- a/arch/riscv/kernel/kexec_image.c
> +++ b/arch/riscv/kernel/kexec_image.c
> @@ -83,8 +83,7 @@ static void *image_load(struct kimage *image,
>  	pr_info("Loaded kernel at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
>  		kbuf.mem, kbuf.bufsz, kbuf.memsz);
>  
> -	ret = load_extra_segments(image, kbuf.mem, kbuf.memsz,
> -				  initrd, initrd_len, cmdline, cmdline_len);
> +	ret = load_extra_segments(image, kbuf.mem, kbuf.memsz);
>  
>  out:
>  	return ret ? ERR_PTR(ret) : NULL;
> diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/machine_kexec_file.c
> index 1d67fb42617a..a8b6767cbf6a 100644
> --- a/arch/riscv/kernel/machine_kexec_file.c
> +++ b/arch/riscv/kernel/machine_kexec_file.c
> @@ -236,53 +236,37 @@ int arch_kexec_apply_relocations_add(struct purgatory_info *pi,
>  
>  
>  int load_extra_segments(struct kimage *image, unsigned long kernel_start,
> -			    unsigned long kernel_len, char *initrd,
> -			    unsigned long initrd_len, char *cmdline,
> -			    unsigned long cmdline_len)
> +			unsigned long kernel_len)
>  {
> -	int ret;
> -	void *fdt;
> +	struct kexec_buf kbuf = {
> +		.image = image,
> +		.buf_min = kernel_start + kernel_len,
> +		.buf_max = PFN_PHYS(max_low_pfn),
> +	};
> +	char *cmdline = image->cmdline_buf;
>  	unsigned long initrd_pbase = 0UL;
> -	struct kexec_buf kbuf = {};
>  	char *modified_cmdline = NULL;
> -
> -	kbuf.image = image;
> -	kbuf.buf_min = kernel_start + kernel_len;
> -	kbuf.buf_max = PFN_PHYS(max_low_pfn);
> +	void *fdt = NULL;
> +	int ret = 0;
>  
>  #ifdef CONFIG_CRASH_DUMP
>  	/* Add elfcorehdr */
>  	if (image->type == KEXEC_TYPE_CRASH) {
> -		void *headers;
> -		unsigned long headers_sz;
> -		ret = crash_prepare_headers(true, &headers, &headers_sz, NULL);
> -		if (ret) {
> -			pr_err("Preparing elf core header failed\n");
> +		ret = kexec_prepare_elf_core_header(image, true, NULL);
> +		if (ret)
>  			goto out;
> -		}
>  
> -		kbuf.buffer = headers;
> -		kbuf.bufsz = headers_sz;
> -		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> -		kbuf.memsz = headers_sz;
>  		kbuf.buf_align = ELF_CORE_HEADER_ALIGN;
>  		kbuf.top_down = true;
> +		kbuf.memsz = image->elf_headers_sz;
>  
> -		ret = kexec_add_buffer(&kbuf);
> -		if (ret) {
> -			vfree(headers);
> +		ret = kexec_add_elf_core_header(image, &kbuf);
> +		if (ret)
>  			goto out;
> -		}
> -		image->elf_headers = headers;
> -		image->elf_load_addr = kbuf.mem;
> -		image->elf_headers_sz = headers_sz;
> -
> -		kexec_dprintk("Loaded elf core header at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> -			      image->elf_load_addr, kbuf.bufsz, kbuf.memsz);
>  
>  		/* Setup cmdline for kdump kernel case */
>  		modified_cmdline = setup_kdump_cmdline(image, cmdline,
> -						       cmdline_len);
> +						       image->cmdline_buf_len);
>  		if (!modified_cmdline) {
>  			pr_err("Setting up cmdline for kdump kernel failed\n");
>  			ret = -EINVAL;
> @@ -311,46 +295,25 @@ int load_extra_segments(struct kimage *image, unsigned long kernel_start,
>  #endif /* CONFIG_ARCH_SUPPORTS_KEXEC_PURGATORY */
>  
>  	/* Add the initrd to the image */
> -	if (initrd != NULL) {
> -		kbuf.buffer = initrd;
> -		kbuf.bufsz = kbuf.memsz = initrd_len;
> +	if (image->initrd_buf) {
>  		kbuf.buf_align = PAGE_SIZE;
>  		kbuf.top_down = true;
> -		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> -		ret = kexec_add_buffer(&kbuf);
> +		ret = kexec_add_initrd(image, &kbuf);
>  		if (ret)
>  			goto out;
>  		initrd_pbase = kbuf.mem;
> -		kexec_dprintk("Loaded initrd at 0x%lx\n", initrd_pbase);
>  	}
>  
>  	/* Add the DTB to the image */
> -	fdt = of_kexec_alloc_and_setup_fdt(image, initrd_pbase,
> -					   initrd_len, cmdline, 0);
> -	if (!fdt) {
> -		pr_err("Error setting up the new device tree.\n");
> -		ret = -EINVAL;
> -		goto out;
> -	}
> -
> -	fdt_pack(fdt);
> -	kbuf.buffer = fdt;
> -	kbuf.bufsz = kbuf.memsz = fdt_totalsize(fdt);
>  	kbuf.buf_align = PAGE_SIZE;
> -	kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
>  	kbuf.top_down = true;
> -	ret = kexec_add_buffer(&kbuf);
> -	if (ret) {
> -		pr_err("Error add DTB kbuf ret=%d\n", ret);
> -		goto out_free_fdt;
> -	}
> +	ret = of_kexec_add_fdt(image, &kbuf, initrd_pbase, cmdline, &fdt);
> +	if (ret)
> +		goto out;
> +
>  	/* Cache the fdt buffer address for memory cleanup */
>  	image->arch.fdt = fdt;
> -	kexec_dprintk("Loaded device tree at 0x%lx\n", kbuf.mem);
> -	goto out;
>  
> -out_free_fdt:
> -	kvfree(fdt);
>  out:
>  	kfree(modified_cmdline);
>  	return ret;


