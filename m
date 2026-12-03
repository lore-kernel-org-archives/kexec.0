Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A43F606A334
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 09:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pp6vaxOY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B8Tx3bXk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yQthc2JFTgxojfnVSiPP5eVYZb0zkbh5M1chqpMV82E=; b=Pp6vaxOYlA0w6Njh8dvUMQojcX
	3p5GoFWdtApTARSjhllhUJ/PSgymQjN+e3vdQvHb0yhMhouo9TWWPAjCa+riVJkIxGrZRj01UVc4h
	9VvI26p56eigOoAUV6/nMFZpSIenb4ILXo/EHWiFGH7sNTqVl9BM1kVV1NrMAYwJQeSfIMGOq7ish
	4SXj+0oKhsN7eqLUHwmh/9SDdpT/nykoShVvcyWv5AB5sGnIvwx/QHFyNB4HB4aLDWAH+MH/65I44
	MXPRjgTB1YS/ZEF+JW/gD/diAVfYy3WJiMVa2CCWiqODCm0PKlbZRdh2DSJRFZ26kGQGuD/n3uvG8
	vFiMC72w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3Rq-0000000E3ja-1xtq;
	Thu, 03 Dec 2026 09:49:54 +0000
Received: from mail-pj2-x04.google.com ([2607:f8b0:4864:39::4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3RX-0000000E3bx-2Tpe
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 09:49:47 +0000
Received: by mail-pj2-x04.google.com with SMTP id d9443c01a7336-2f14313e64eso20709765ad.0
        for <kexec@lists.infradead.org>; Thu, 03 Dec 2026 01:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291374; x=1796896174; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yQthc2JFTgxojfnVSiPP5eVYZb0zkbh5M1chqpMV82E=;
        b=B8Tx3bXkRHAqOMkkJ32fdZVnxouN2YgtkchRkH167+NpDPwYUFxdzthwivUGzLCAVk
         UU6/UAU0hAv0Nl5HPKk8yzP78bBjmfX5SuELARpXSpZKtycln7KvmzlJd72fPOqlbryf
         jOJ+y2PCaDzShjsFGSnYE1brpxloaYb29TcQ0N+JF+wdeOtNgcQV0h73rcgvZh2Vh7OE
         Fnp4FBHa1YwkFtL699Zi04+8KofvlP0RG7OE/UMeUpS04B+sZ3ii98vPq37fIda6OBMG
         ko7N1SeRs2JoFQoycf4vcln5LQOQqrXocrBRcPnFN5asvmMr+01el2+G8i18j1tSFRC7
         DZ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291374; x=1796896174;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQthc2JFTgxojfnVSiPP5eVYZb0zkbh5M1chqpMV82E=;
        b=TBeHvE9ZLsYeaFcK2nNb6XeQ0OFknXMG7bIkVy0tgCzqvqU4weElsbmMqhkoY8dfvF
         olnQqPZW8/Lj87ejXctjlKW1hyOV5WZS4aLAqaUpaVw+VHnYNMXWug72Xx9EtOxOlf62
         DMGSB9LN4j5B5QPHpafNWFlO33EKpowNp1Z7TzcTCneKvSWmKt3BgBLReNlJc57oBkgm
         xl1ZdTsBMF7KHSLGTaEl5VH+HkAADnRKxZhVpiVzRkp580bpg1u6CC5TgFvLEKVIkJ1b
         ViAemmGauy8G4ELPdYI4P2pDrLGMb4PnzVk/vXwAQQs1ANjIwNidqMzRq9220nlMegM9
         /v+A==
X-Forwarded-Encrypted: i=1; AL+hErGdC6qcqysFBHE3BMNDkBw8cfFNX29CTXTluZa1pOSZUGErGr2Wv44IBsE1Q50Y2cBadQOswA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9RLHtgGdBNISTkIIZ5vrim8NRjumfm2U6/MrXyiLoGTLL4NnhT
	Z2RP+GLaDFYa+Vsy07cUqBE98zxGLsKasQedCdWkou2axG8Q74ZNChgO
X-Gm-Gg: AZFdTZelnranBDNy/QLn/HKAGFwg0eyWrxX7nkyU/MduBBm4jQ6y0Q31+X+Tn4jPvRB
	jUT0LvBio00HFW+iqZVh/2QKzjCeMPKebGfDirrNI9KJBx9dX5edXDjnNuqJMlvn3EA6sGtMoG2
	bjge+7wJywbOQ4CX7Z6PwjYrFCl0ce5dNkaewhPpZAS3EjF8gtCnI1Rmv3WDBr9J66K0GlT8McA
	xBq6eqhdpTriK0EKLb1gO8cUxEb9co7ovYGPK3qtMLu76Mf6Cbkp5pxlQtxWXruP/Dy65SMicum
	RU1NiuNdLBpRf+ou4DzDmZuhQel+PzEUyMreQ30ZZ0iFBL/tfDlNJcM9dW0FYPZoLor9AoniKna
	vuxU17wfkY9hwDV6s5HRHmNPc9tqF0v5HSJjmQrd5weExRUvKSfEEqe6prpG00RhkbhRs/f9p4E
	jTXYJj8rsXwqCbcup9QtqST3ViunIa2EBRNOXCNK+d9HXBOitSu+XD3bDG12hvn90lK5DGvTgZs
	Xeel4se7UgwHxdkl+Eq+E1DG0R8Wa2qNwM4H07sIjcxrvNYYsmi6ty7WI5pHThGzjQOoSmjaQKE
	oV3wAyi2OXTtXyDnmoxIO3ZgvRZUBFElpLDiIjiofYCJ+K3s
X-Received: by 2002:a17:903:987:b0:2f1:7311:e4bc with SMTP id d9443c01a7336-2f17311e633mr58757725ad.18.1796291374219;
        Thu, 03 Dec 2026 01:49:34 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f15f6c27cfsm47337065ad.35.2026.12.03.01.49.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:49:33 -0800 (PST)
Date: Thu, 3 Dec 2026 17:48:52 +0800
From: Wandun Chen <chenwandun1@gmail.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au, 
	npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	hpa@zytor.com, robh@kernel.org, saravanak@kernel.org, akpm@linux-foundation.org, 
	baoquan.he@linux.dev, rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
	ben@cressey.dev, leitao@debian.org, mpilaniy@redhat.com, yeoreum.yun@arm.com, 
	coiby.xu@gmail.com, Yeking@red54.com, prudo@redhat.com, bradley.morgan@linux.dev, 
	sourabhjain@linux.ibm.com, blum@kernel.org, hbathini@linux.ibm.com, qirui.001@bytedance.com, 
	hui.wang@canonical.com, sohammetha01@gmail.com, guoren@kernel.org, gaohan@iscas.ac.cn, 
	ionut.nechita@windriver.com, vishal.l.verma@intel.com, seanjc@google.com, ardb@kernel.org, 
	arnd@arndb.de, tzimmermann@suse.de, kas@kernel.org, rick.p.edgecombe@intel.com, 
	mhklinux@outlook.com, piliu@redhat.com, shradhagupta@linux.microsoft.com, 
	thuth@redhat.com, ebiggers@kernel.org, me@linux.beauty, mclapinski@google.com, 
	graf@amazon.com, tangyouling@kylinos.cn, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	kexec@lists.infradead.org
Subject: Re: [PATCH v9 02/11] kexec: Add helpers to load the elf core header,
 initrd and FDT
Message-ID: <6qertvtuc6g7lx2f2r4pmvivbhw6m3orwlg5m6k3kr3kshzaqy@w33lihepgyhd>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-3-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127100925.3019877-3-ruanjinjie@huawei.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_014935_653812_45B93DEF 
X-CRM114-Status: GOOD (  31.33  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 06:09:16PM +0800, Jinjie Ruan wrote:
> arm64, LoongArch and RISC-V load the kdump kernel's elf core header and
> initrd by hand, and arm64 and RISC-V also build the device tree for the
> kexec kernel and place it as a segment.  Add helpers for them so that
> every architecture keeps its own placement policy, which the caller
> puts into the kexec_buf:
> 
> - kexec_prepare_elf_core_header() builds the header once per image and
>   returns the number of memory ranges, which x86 needs to size its
>   crash hotplug reservation.
> 
> - kexec_add_elf_core_header() places the prepared header as a segment.
>   The caller provides the kexec_buf with its placement policy and the
>   size to reserve: x86 and powerpc put their crash hotplug reservation
>   there, the other architectures the header size.
> 
> - kexec_add_initrd() places the initrd from the image.
> 
> - of_kexec_add_fdt() builds the device tree for the kexec kernel, packs
>   it and places it.
> 
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Suggested-by: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  drivers/of/kexec.c    | 35 +++++++++++++++++++++++++
>  include/linux/kexec.h |  6 +++++
>  include/linux/of.h    |  4 +++
>  kernel/kexec_file.c   | 60 +++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 105 insertions(+)
> 
> diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
> index bb4e0d9bfd38..a6f07c33fc40 100644
> --- a/drivers/of/kexec.c
> +++ b/drivers/of/kexec.c
> @@ -533,3 +533,38 @@ void *of_kexec_alloc_and_setup_fdt(const struct kimage *image,
>  
>  	return fdt;
>  }
> +
> +int of_kexec_add_fdt(struct kimage *image, struct kexec_buf *kbuf,
> +		     unsigned long initrd_load_addr, const char *cmdline,
> +		     void **fdt)
> +{
> +	void *new_fdt;
> +	int ret;
> +
> +	new_fdt = of_kexec_alloc_and_setup_fdt(image, initrd_load_addr,
> +					       image->initrd_buf_len,
> +					       cmdline, 0);
> +	if (!new_fdt) {
> +		pr_err("Preparing for new dtb failed\n");
> +		return -EINVAL;
> +	}
> +
> +	fdt_pack(new_fdt);
> +
> +	kbuf->buffer = new_fdt;
> +	kbuf->bufsz = kbuf->memsz = fdt_totalsize(new_fdt);
> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
> +
> +	ret = kexec_add_buffer(kbuf);
> +	if (ret) {
> +		kvfree(new_fdt);
> +		return ret;
> +	}
> +
> +	*fdt = new_fdt;
> +
> +	kexec_dprintk("Loaded dtb at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> +		      kbuf->mem, kbuf->bufsz, kbuf->memsz);
> +
> +	return 0;
> +}
> diff --git a/include/linux/kexec.h b/include/linux/kexec.h
> index bac11e940e74..491046a90ffa 100644
> --- a/include/linux/kexec.h
> +++ b/include/linux/kexec.h
> @@ -258,6 +258,12 @@ int kexec_kernel_verify_pe_sig(const char *kernel, unsigned long kernel_len);
>  
>  extern int kexec_add_buffer(struct kexec_buf *kbuf);
>  int kexec_locate_mem_hole(struct kexec_buf *kbuf);
> +int kexec_add_initrd(struct kimage *image, struct kexec_buf *kbuf);
> +#ifdef CONFIG_CRASH_DUMP
> +int kexec_prepare_elf_core_header(struct kimage *image, bool need_kernel_map,
> +				  unsigned long *nr_ranges);
> +int kexec_add_elf_core_header(struct kimage *image, struct kexec_buf *kbuf);
> +#endif
>  
>  #ifndef arch_kexec_apply_relocations_add
>  /*
> diff --git a/include/linux/of.h b/include/linux/of.h
> index 44d83133a65a..5934097e7a21 100644
> --- a/include/linux/of.h
> +++ b/include/linux/of.h
> @@ -480,10 +480,14 @@ int of_map_msi_id(const struct device_node *np, u32 id,
>  phys_addr_t of_dma_get_max_cpu_address(struct device_node *np);
>  
>  struct kimage;
> +struct kexec_buf;
>  void *of_kexec_alloc_and_setup_fdt(const struct kimage *image,
>  				   unsigned long initrd_load_addr,
>  				   unsigned long initrd_len,
>  				   const char *cmdline, size_t extra_fdt_size);
> +int of_kexec_add_fdt(struct kimage *image, struct kexec_buf *kbuf,
> +		     unsigned long initrd_load_addr, const char *cmdline,
> +		     void **fdt);
>  #else /* CONFIG_OF */
>  
>  static inline void of_core_init(void)
> diff --git a/kernel/kexec_file.c b/kernel/kexec_file.c
> index 1f128c6e6fa3..66f389346c2b 100644
> --- a/kernel/kexec_file.c
> +++ b/kernel/kexec_file.c
> @@ -109,6 +109,66 @@ static void kexec_free_elf_headers(struct kimage *image)
>  	image->elf_headers_sz = 0;
>  }
>  
> +#ifdef CONFIG_CRASH_DUMP
> +int kexec_prepare_elf_core_header(struct kimage *image, bool need_kernel_map,
> +				  unsigned long *nr_ranges)
> +{
> +	int ret;
> +
> +	/*
> +	 * The header does not depend on where the segments are placed, so
> +	 * the loaders' placement retries can reuse the same build.
> +	 */
> +	if (image->elf_headers)
> +		return 0;

The header is now built only at the first attempt and reused afterwards,
if new memory is hotplugged after that build, the reused header would miss
the newly added memory and the resulting vmcore would not cover it, is that
right?

Thanks,
Wandun
> +
> +	ret = crash_prepare_headers(need_kernel_map, &image->elf_headers,
> +				    &image->elf_headers_sz, nr_ranges);
> +	if (ret)
> +		pr_err("Preparing elf core header failed\n");
> +
> +	return ret;
> +}
> +
> +int kexec_add_elf_core_header(struct kimage *image, struct kexec_buf *kbuf)
> +{
> +	int ret;
> +
> +	kbuf->buffer = image->elf_headers;
> +	kbuf->bufsz = image->elf_headers_sz;
> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
> +
> +	ret = kexec_add_buffer(kbuf);
> +	if (ret)
> +		return ret;
> +
> +	image->elf_load_addr = kbuf->mem;
> +
> +	kexec_dprintk("Loaded elf core header at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> +		      image->elf_load_addr, kbuf->bufsz, kbuf->memsz);
> +
> +	return 0;
> +}
> +#endif /* CONFIG_CRASH_DUMP */
> +
> +int kexec_add_initrd(struct kimage *image, struct kexec_buf *kbuf)
> +{
> +	int ret;
> +
> +	kbuf->buffer = image->initrd_buf;
> +	kbuf->bufsz = kbuf->memsz = image->initrd_buf_len;
> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
> +
> +	ret = kexec_add_buffer(kbuf);
> +	if (ret)
> +		return ret;
> +
> +	kexec_dprintk("Loaded initrd at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> +		      kbuf->mem, kbuf->bufsz, kbuf->memsz);
> +
> +	return 0;
> +}
> +
>  /*
>   * Free up memory used by kernel, initrd, and command line. This is temporary
>   * memory allocation which is not needed any more after these buffers have
> -- 
> 2.34.1
> 

