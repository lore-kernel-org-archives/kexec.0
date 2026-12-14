Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A078606A327
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 07:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q+nkjbm+;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bXPGFLSD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+UDmAN3ScUom9UT78wdzc8yq5WCBPa2CnImIEtL302g=; b=q+nkjbm+VknqX1
	hOyywxcEc6jhk1wNvBDQ6AAsYrJ/NbOyRAZRUUw4ySNNMp/rnkQRrSkUycGTjenVZN/695yVmkThH
	rqoBnvn0AsO1b68245gA2974RgVKR8DPthmddatBw19J0QgTpPx4PBU4qUKFmzIpgB+mgcuUS0oZr
	0K4kolBGs6DxgRtnnR1L46XCrBd7bv5KWNIn1avUAfQILfaccwhmuwyYW+cxTnCU2avlP/gSAJx6V
	Oi6Z3LgffOB/IJ52MLZS6kt8BhkaXdJ/6DGy1xA2ndl+IXi9ckd2jbnJwqZM+4pXb/ZUfc3V3110E
	SDcXkuWrnqQ0CgtM3PSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0x7-00000006an5-15wN;
	Mon, 14 Dec 2026 07:58:33 +0000
Received: from canpmsgout09.his.huawei.com ([113.46.200.224])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0x3-00000006amI-1Aps;
	Mon, 14 Dec 2026 07:58:31 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=+UDmAN3ScUom9UT78wdzc8yq5WCBPa2CnImIEtL302g=;
	b=bXPGFLSDvEXeQ4kQV9e7z9uC0l40zrncMeOtu53/zZGYekRSLhMdg/0iigjApROA70E5tN1zv
	8Pt3TRfFCVKhgr1n9qQwbk/HcQRnadVnjV+QwDLooSWl4oDXXTYNtUpDGqTXsLqDuefOk4/p395
	VdWfZmNEBxpiX2JGittv2sM=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jnsvY62Ycz1cynV;
	Mon, 14 Dec 2026 15:56:41 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 4B51040563;
	Mon, 14 Dec 2026 15:58:19 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 15:58:16 +0800
Message-ID: <c66454ea-9572-4dcd-8394-9750f1c6fcc2@huawei.com>
Date: Mon, 14 Dec 2026 15:58:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 03/11] arm64: kexec_file: Load the other segments with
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
 <20261127100925.3019877-4-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261127100925.3019877-4-ruanjinjie@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_235830_010650_6649425E 
X-CRM114-Status: GOOD (  18.36  )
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

Hi Catalin, Breno,

Do you agree with this refactoring direction? As Mike pointed out, your
acked-by and reviewed-by are very much needed.

Thanks,
Jinjie

在 2026/11/27 18:09, Jinjie Ruan 写道:
> Use the common segment helpers to load the elf core header, the initrd
> and the DTB instead of open coding them.  The initrd and the command line
> come from the image.
> 
> Cc: Catalin Marinas <catalin.marinas@arm.com>
> Cc: Will Deacon <will@kernel.org>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  arch/arm64/include/asm/kexec.h         |  4 +-
>  arch/arm64/kernel/kexec_image.c        |  3 +-
>  arch/arm64/kernel/machine_kexec_file.c | 81 ++++++--------------------
>  3 files changed, 20 insertions(+), 68 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kexec.h b/arch/arm64/include/asm/kexec.h
> index 0be042ec22c1..f844fb5fe3ef 100644
> --- a/arch/arm64/include/asm/kexec.h
> +++ b/arch/arm64/include/asm/kexec.h
> @@ -127,9 +127,7 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image);
>  #define arch_kimage_file_post_load_cleanup arch_kimage_file_post_load_cleanup
>  
>  extern int load_other_segments(struct kimage *image,
> -		unsigned long kernel_load_addr, unsigned long kernel_size,
> -		char *initrd, unsigned long initrd_len,
> -		char *cmdline);
> +		unsigned long kernel_load_addr, unsigned long kernel_size);
>  #endif
>  
>  #endif /* __ASSEMBLER__ */
> diff --git a/arch/arm64/kernel/kexec_image.c b/arch/arm64/kernel/kexec_image.c
> index f4ad22447259..a2a7c283b331 100644
> --- a/arch/arm64/kernel/kexec_image.c
> +++ b/arch/arm64/kernel/kexec_image.c
> @@ -104,8 +104,7 @@ static void *image_load(struct kimage *image,
>  		/* Try to load additional data */
>  		kernel_segment = &image->segment[kernel_segment_number];
>  		ret = load_other_segments(image, kernel_segment->mem,
> -					  kernel_segment->memsz, initrd,
> -					  initrd_len, cmdline);
> +					  kernel_segment->memsz);
>  		if (!ret)
>  			break;
>  
> diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/machine_kexec_file.c
> index 097ee397e949..dff2cd613f87 100644
> --- a/arch/arm64/kernel/machine_kexec_file.c
> +++ b/arch/arm64/kernel/machine_kexec_file.c
> @@ -68,54 +68,33 @@ int arch_crash_populate_cmem(struct crash_mem *cmem)
>   * valid locations, this function will undo changes to the image and return non
>   * zero.
>   */
> -int load_other_segments(struct kimage *image,
> -			unsigned long kernel_load_addr,
> -			unsigned long kernel_size,
> -			char *initrd, unsigned long initrd_len,
> -			char *cmdline)
> +int load_other_segments(struct kimage *image, unsigned long kernel_load_addr,
> +			unsigned long kernel_size)
>  {
> -	struct kexec_buf kbuf = {};
> +	unsigned long initrd_load_addr = 0, orig_segments = image->nr_segments;
> +	struct kexec_buf kbuf = {
> +		.image = image,
> +		/* not allocate anything below the kernel */
> +		.buf_min = kernel_load_addr + kernel_size,
> +		.buf_max = ULONG_MAX,
> +	};
>  	void *dtb = NULL;
> -	unsigned long initrd_load_addr = 0, dtb_len,
> -		      orig_segments = image->nr_segments;
>  	int ret = 0;
>  
> -	kbuf.image = image;
> -	/* not allocate anything below the kernel */
> -	kbuf.buf_min = kernel_load_addr + kernel_size;
> -
>  #ifdef CONFIG_CRASH_DUMP
>  	/* load elf core header */
> -	void *headers;
> -	unsigned long headers_sz;
>  	if (image->type == KEXEC_TYPE_CRASH) {
> -		ret = crash_prepare_headers(true, &headers, &headers_sz, NULL);
> -		if (ret) {
> -			pr_err("Preparing elf core header failed\n");
> +		ret = kexec_prepare_elf_core_header(image, true, NULL);
> +		if (ret)
>  			goto out_err;
> -		}
>  
> -		kbuf.buffer = headers;
> -		kbuf.bufsz = headers_sz;
> -		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> -		kbuf.memsz = headers_sz;
>  		kbuf.buf_align = SZ_64K; /* largest supported page size */
> -		kbuf.buf_max = ULONG_MAX;
>  		kbuf.top_down = true;
> +		kbuf.memsz = image->elf_headers_sz;
>  
> -		ret = kexec_add_buffer(&kbuf);
> -		if (ret) {
> -			vfree(headers);
> +		ret = kexec_add_elf_core_header(image, &kbuf);
> +		if (ret)
>  			goto out_err;
> -		}
> -
> -		vfree(image->elf_headers);
> -		image->elf_headers = headers;
> -		image->elf_load_addr = kbuf.mem;
> -		image->elf_headers_sz = headers_sz;
> -
> -		kexec_dprintk("Loaded elf core header at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> -			      image->elf_load_addr, kbuf.bufsz, kbuf.memsz);
>  
>  		ret = crash_load_dm_crypt_keys(image);
>  		if (ret)
> @@ -124,56 +103,32 @@ int load_other_segments(struct kimage *image,
>  #endif
>  
>  	/* load initrd */
> -	if (initrd) {
> -		kbuf.buffer = initrd;
> -		kbuf.bufsz = initrd_len;
> -		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> -		kbuf.memsz = initrd_len;
> +	if (image->initrd_buf) {
>  		kbuf.buf_align = 0;
>  		/* within 1GB-aligned window of up to 32GB in size */
>  		kbuf.buf_max = round_down(kernel_load_addr, SZ_1G)
>  						+ (unsigned long)SZ_1G * 32;
>  		kbuf.top_down = false;
>  
> -		ret = kexec_add_buffer(&kbuf);
> +		ret = kexec_add_initrd(image, &kbuf);
>  		if (ret)
>  			goto out_err;
>  		initrd_load_addr = kbuf.mem;
> -
> -		kexec_dprintk("Loaded initrd at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> -			      initrd_load_addr, kbuf.bufsz, kbuf.memsz);
>  	}
>  
>  	/* load dtb */
> -	dtb = of_kexec_alloc_and_setup_fdt(image, initrd_load_addr,
> -					   initrd_len, cmdline, 0);
> -	if (!dtb) {
> -		pr_err("Preparing for new dtb failed\n");
> -		ret = -EINVAL;
> -		goto out_err;
> -	}
> -
> -	/* trim it */
> -	fdt_pack(dtb);
> -	dtb_len = fdt_totalsize(dtb);
> -	kbuf.buffer = dtb;
> -	kbuf.bufsz = dtb_len;
> -	kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> -	kbuf.memsz = dtb_len;
>  	/* not across 2MB boundary */
>  	kbuf.buf_align = SZ_2M;
>  	kbuf.buf_max = ULONG_MAX;
>  	kbuf.top_down = true;
>  
> -	ret = kexec_add_buffer(&kbuf);
> +	ret = of_kexec_add_fdt(image, &kbuf, initrd_load_addr,
> +			       image->cmdline_buf, &dtb);
>  	if (ret)
>  		goto out_err;
>  	image->arch.dtb = dtb;
>  	image->arch.dtb_mem = kbuf.mem;
>  
> -	kexec_dprintk("Loaded dtb at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> -		      kbuf.mem, kbuf.bufsz, kbuf.memsz);
> -
>  	return 0;
>  
>  out_err:


