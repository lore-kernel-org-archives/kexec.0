Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C628606A33B
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 12:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jfcZfgr3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyyeG9LL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lg4NiCX96LuJcuWlm+E/MTfgjkITSFPl/CFP+c+M4UI=; b=jfcZfgr3K3uox3
	zraPgo792X39LXolIf+b2v63y0jDW54dY4XzqX6q6Y0F0LEWbUWCKcPp7aKKZWWBZEg1PtMFH0noi
	mcH3N4xjwAGEbgn2WyH7oZopLC7D/+MuLsS7PAM/Zlxo/af7mJoyfpuJKJAnYnpo1cOb/hBhKPNHU
	PAapEwGSUYXYfhfpltDfZvbaUy/3eViDR3CPY0tgJb9YECru+5S+L80rdT2mRgiI6ELcSftXJwZMT
	HwNGd7UjlPtVIDxxUJMxc51OovDzkRZJVl6eeB4bb6lQkIxqkm5xGP6+VPqV5lxxUcZqbSlFFqM+4
	GBsV5lfLRzM5dtE++4Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5bD-0000000EWwD-0mBu;
	Thu, 03 Dec 2026 12:07:43 +0000
Received: from mail-pj2-x07.google.com ([2607:f8b0:4864:39::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5b6-0000000EWsb-1rdm
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 12:07:39 +0000
Received: by mail-pj2-x07.google.com with SMTP id d9443c01a7336-2efc8c9ba9fso47932485ad.0
        for <kexec@lists.infradead.org>; Thu, 03 Dec 2026 04:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299655; x=1796904455; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lg4NiCX96LuJcuWlm+E/MTfgjkITSFPl/CFP+c+M4UI=;
        b=GyyeG9LL4j113c8LAuyMxjsvRoQuZcNbo71cWgKaJhSr0rbJUsNwimL1OtgrVJ1Ssr
         9JBE8hjdiR9ctKqxVnXWObvgUQTjQP8ljDvvk2youVXtun5t+QmTDXEI1fEyiGpBnYd2
         g2MwovSxqWbASM9KbglhZIU/UBISygQCsAkgyAi47IMObmO4tENMZVY+1iJDbPfwaWuv
         UmXZfR6igpxb7ah1FIAqseLRetGfOe8vzLOyMTM0D/YGCkNEz9ljiOpA1V3ZfYxI605N
         Xyoewki9Sl+lDim/wRFsKqNBcd4DC/zv6iMzl5YhJmFhVjKI3AHz8TPyaepnEPT08W8v
         3GOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299655; x=1796904455;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lg4NiCX96LuJcuWlm+E/MTfgjkITSFPl/CFP+c+M4UI=;
        b=uyBAdzpG+nrYVvG9wi1t3AgC932/f9Y6KTSV97M/FM3RWpmJiJCAvOJaoI6eQBN5D6
         lcULKj0QQdNVYnwzw7jgVfNRfpFRisnzuASeSW9sOMI+uHqp/vpMaT4rPZ4xXyPy3xkz
         CL1IzV5A0rzHkqRQwuEjiBmlBhOXWcimaWjmESfGRTdRodMIWNIEheevoNfeJj1+7MhA
         Do+wzummTBThPpBwJQvAraUjHB6YIEbuFZJzYEKBdShFkbMR05QgCArGCbb37k5wNEl+
         D2o8IfmORdBllK4IEPBCqAZq+6c6D64RgsBTuJkxAZtAdjAaNM+cG3HLt40C6nyLeTEP
         nHvw==
X-Forwarded-Encrypted: i=1; AL+hErEvZ5y7rxa8Tgr+fpOi3GkDHQdL/LA80ELVLLKqPbdyqnLMQOJMhKE7Gdj1KH/RkBXqyM2rYg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+x5fwilZOsuf0FBBcIJhHlfOXldIf7zyKHvbA21OgbKGXFSnDK
	+Pg2miPiQInDO+EdseRJDlyYwNV8Z1rvdh2YkLYKxlbJealHF/1f7HKW
X-Gm-Gg: AZFdTZe/bRmnuQTUDO4FJ/yy1cVRGklwXS3oT8YDF3C+qdFaxsqzpx1qhCG+v3RoBcZ
	PrYCUZzwfksHtvTxKxz3FTuUiSrSjpZ+KJXko/A9quea/rnDEXPETJErpWZ9FQtwa03e7rl71o3
	mzAqFbmPXCBaoaLEsAX9qoK6AvAqb6oQEWOgUwVpinxKkrD5futvoqXSaFqRH4xLYgYGlM+fTwE
	Kxg+NVvRYaAb5BKJ1ehdG7Cn+TYqmP9INReQe48usq1YYduPGKBBVH54E1Wzkd8qr8h6vlGNRt5
	U2KitoHS64aw1BVUh8AUGnJKS7nO8EU6fjUSBIfmFBO6t9QXB5/S1ZF0rBliDTplMJx1UcX7Q+k
	q51nkeJNhyG9i5HqtgPaejG/UUid9wPT1qyv6G0QGvYoc3Fkg4Y1XD0kKCHBU5T+OSB5DIO3xUl
	/icqWX/6VnKT/KmhxHr/Mq1IiE9TttbKAwfuTgESZjHPNT/g9qdhIMU/h73R5M5PmjbSF1k8vcj
	ZqoNfEHyWqXonHFSnayLGYUUMCx9BHKQqg9Q0ZliatHkTybU8+dtf4AWSjfnrVuEymiwaUp3QE5
	xmTGxhHdiAabgfxnRl5S7RvWokM6qOKaWsY=
X-Received: by 2002:a17:902:f70f:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f03f118282mr386212085ad.23.1796299655195;
        Thu, 03 Dec 2026 04:07:35 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f14c8a7281sm70278855ad.61.2026.12.03.04.07.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:07:34 -0800 (PST)
Message-ID: <daf856ba-9a50-4979-b4a4-449b767dde14@gmail.com>
Date: Thu, 3 Dec 2026 20:07:10 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 02/11] kexec: Add helpers to load the elf core header,
 initrd and FDT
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
 Yeking@red54.com, prudo@redhat.com, bradley.morgan@linux.dev,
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
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-3-ruanjinjie@huawei.com>
 <6qertvtuc6g7lx2f2r4pmvivbhw6m3orwlg5m6k3kr3kshzaqy@w33lihepgyhd>
 <0f6c7c68-ef84-4e7f-90f7-e267d8d34756@huawei.com>
Content-Language: en-US
From: Wandun <chenwandun1@gmail.com>
In-Reply-To: <0f6c7c68-ef84-4e7f-90f7-e267d8d34756@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_040736_507328_C37B7C6E 
X-CRM114-Status: GOOD (  29.49  )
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 19:12, Jinjie Ruan wrote:
> 
> Hi Wandun,
> 
> 在 2026/12/3 17:48, Wandun Chen 写道:
>> On Fri, Nov 27, 2026 at 06:09:16PM +0800, Jinjie Ruan wrote:
>>> arm64, LoongArch and RISC-V load the kdump kernel's elf core header and
>>> initrd by hand, and arm64 and RISC-V also build the device tree for the
>>> kexec kernel and place it as a segment.  Add helpers for them so that
>>> every architecture keeps its own placement policy, which the caller
>>> puts into the kexec_buf:
>>>
>>> - kexec_prepare_elf_core_header() builds the header once per image and
>>>   returns the number of memory ranges, which x86 needs to size its
>>>   crash hotplug reservation.
>>>
>>> - kexec_add_elf_core_header() places the prepared header as a segment.
>>>   The caller provides the kexec_buf with its placement policy and the
>>>   size to reserve: x86 and powerpc put their crash hotplug reservation
>>>   there, the other architectures the header size.
>>>
>>> - kexec_add_initrd() places the initrd from the image.
>>>
>>> - of_kexec_add_fdt() builds the device tree for the kexec kernel, packs
>>>   it and places it.
>>>
>>> Cc: Andrew Morton <akpm@linux-foundation.org>
>>> Cc: Baoquan He <baoquan.he@linux.dev>
>>> Cc: Mike Rapoport <rppt@kernel.org>
>>> Suggested-by: Mike Rapoport <rppt@kernel.org>
>>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
>>> ---
>>>  drivers/of/kexec.c    | 35 +++++++++++++++++++++++++
>>>  include/linux/kexec.h |  6 +++++
>>>  include/linux/of.h    |  4 +++
>>>  kernel/kexec_file.c   | 60 +++++++++++++++++++++++++++++++++++++++++++
>>>  4 files changed, 105 insertions(+)
>>>
>>> diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
>>> index bb4e0d9bfd38..a6f07c33fc40 100644
>>> --- a/drivers/of/kexec.c
>>> +++ b/drivers/of/kexec.c
>>> @@ -533,3 +533,38 @@ void *of_kexec_alloc_and_setup_fdt(const struct kimage *image,
>>>  
>>>  	return fdt;
>>>  }
>>> +
>>> +int of_kexec_add_fdt(struct kimage *image, struct kexec_buf *kbuf,
>>> +		     unsigned long initrd_load_addr, const char *cmdline,
>>> +		     void **fdt)
>>> +{
>>> +	void *new_fdt;
>>> +	int ret;
>>> +
>>> +	new_fdt = of_kexec_alloc_and_setup_fdt(image, initrd_load_addr,
>>> +					       image->initrd_buf_len,
>>> +					       cmdline, 0);
>>> +	if (!new_fdt) {
>>> +		pr_err("Preparing for new dtb failed\n");
>>> +		return -EINVAL;
>>> +	}
>>> +
>>> +	fdt_pack(new_fdt);
>>> +
>>> +	kbuf->buffer = new_fdt;
>>> +	kbuf->bufsz = kbuf->memsz = fdt_totalsize(new_fdt);
>>> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
>>> +
>>> +	ret = kexec_add_buffer(kbuf);
>>> +	if (ret) {
>>> +		kvfree(new_fdt);
>>> +		return ret;
>>> +	}
>>> +
>>> +	*fdt = new_fdt;
>>> +
>>> +	kexec_dprintk("Loaded dtb at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
>>> +		      kbuf->mem, kbuf->bufsz, kbuf->memsz);
>>> +
>>> +	return 0;
>>> +}
>>> diff --git a/include/linux/kexec.h b/include/linux/kexec.h
>>> index bac11e940e74..491046a90ffa 100644
>>> --- a/include/linux/kexec.h
>>> +++ b/include/linux/kexec.h
>>> @@ -258,6 +258,12 @@ int kexec_kernel_verify_pe_sig(const char *kernel, unsigned long kernel_len);
>>>  
>>>  extern int kexec_add_buffer(struct kexec_buf *kbuf);
>>>  int kexec_locate_mem_hole(struct kexec_buf *kbuf);
>>> +int kexec_add_initrd(struct kimage *image, struct kexec_buf *kbuf);
>>> +#ifdef CONFIG_CRASH_DUMP
>>> +int kexec_prepare_elf_core_header(struct kimage *image, bool need_kernel_map,
>>> +				  unsigned long *nr_ranges);
>>> +int kexec_add_elf_core_header(struct kimage *image, struct kexec_buf *kbuf);
>>> +#endif
>>>  
>>>  #ifndef arch_kexec_apply_relocations_add
>>>  /*
>>> diff --git a/include/linux/of.h b/include/linux/of.h
>>> index 44d83133a65a..5934097e7a21 100644
>>> --- a/include/linux/of.h
>>> +++ b/include/linux/of.h
>>> @@ -480,10 +480,14 @@ int of_map_msi_id(const struct device_node *np, u32 id,
>>>  phys_addr_t of_dma_get_max_cpu_address(struct device_node *np);
>>>  
>>>  struct kimage;
>>> +struct kexec_buf;
>>>  void *of_kexec_alloc_and_setup_fdt(const struct kimage *image,
>>>  				   unsigned long initrd_load_addr,
>>>  				   unsigned long initrd_len,
>>>  				   const char *cmdline, size_t extra_fdt_size);
>>> +int of_kexec_add_fdt(struct kimage *image, struct kexec_buf *kbuf,
>>> +		     unsigned long initrd_load_addr, const char *cmdline,
>>> +		     void **fdt);
>>>  #else /* CONFIG_OF */
>>>  
>>>  static inline void of_core_init(void)
>>> diff --git a/kernel/kexec_file.c b/kernel/kexec_file.c
>>> index 1f128c6e6fa3..66f389346c2b 100644
>>> --- a/kernel/kexec_file.c
>>> +++ b/kernel/kexec_file.c
>>> @@ -109,6 +109,66 @@ static void kexec_free_elf_headers(struct kimage *image)
>>>  	image->elf_headers_sz = 0;
>>>  }
>>>  
>>> +#ifdef CONFIG_CRASH_DUMP
>>> +int kexec_prepare_elf_core_header(struct kimage *image, bool need_kernel_map,
>>> +				  unsigned long *nr_ranges)
>>> +{
>>> +	int ret;
>>> +
>>> +	/*
>>> +	 * The header does not depend on where the segments are placed, so
>>> +	 * the loaders' placement retries can reuse the same build.
>>> +	 */
>>> +	if (image->elf_headers)
>>> +		return 0;
>>
>> The header is now built only at the first attempt and reused afterwards,
>> if new memory is hotplugged after that build, the reused header would miss
>> the newly added memory and the resulting vmcore would not cover it, is that
>> right?
> 
> The header is built once per image when calling kexec_file_load(). The
> arm64/LoongArch retries only try another segment placement,
> they never change the memory map, so rebuilding the header on every
> retry repeats the same work.
> 
> A hotplug that happens after the image is loaded is a separate path.
> On x86, RISC-V and Powerpc, crash_handle_hotplug_event() will update
> the elfcorehdr in place using crash_prepare_headers() directly, so the
> vmcore still covers the new memory.
> 
> On arm64 and LoongArch that support does not exist yet and the header
> has always been a load-time snapshot; this change does not alter that.

Consider the case where load_other_segments() runs more than once: if
the first attempt fails, the elf header has already been built and
stored in image->elf_headers. If a memory hotplug happens at that point,
the next retry still reuses the old header. Before this patch, each retry
freed the previously built header and rebuilt it from scratch, so a later
retry would have picked up the new memory map. So there is a small behavior
change here, is that right?


Thanks,
Wandun

> 
> Best regards,
> Jinjie
> 
>>
>> Thanks,
>> Wandun
>>> +
>>> +	ret = crash_prepare_headers(need_kernel_map, &image->elf_headers,
>>> +				    &image->elf_headers_sz, nr_ranges);
>>> +	if (ret)
>>> +		pr_err("Preparing elf core header failed\n");
>>> +
>>> +	return ret;
>>> +}
>>> +
>>> +int kexec_add_elf_core_header(struct kimage *image, struct kexec_buf *kbuf)
>>> +{
>>> +	int ret;
>>> +
>>> +	kbuf->buffer = image->elf_headers;
>>> +	kbuf->bufsz = image->elf_headers_sz;
>>> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
>>> +
>>> +	ret = kexec_add_buffer(kbuf);
>>> +	if (ret)
>>> +		return ret;
>>> +
>>> +	image->elf_load_addr = kbuf->mem;
>>> +
>>> +	kexec_dprintk("Loaded elf core header at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
>>> +		      image->elf_load_addr, kbuf->bufsz, kbuf->memsz);
>>> +
>>> +	return 0;
>>> +}
>>> +#endif /* CONFIG_CRASH_DUMP */
>>> +
>>> +int kexec_add_initrd(struct kimage *image, struct kexec_buf *kbuf)
>>> +{
>>> +	int ret;
>>> +
>>> +	kbuf->buffer = image->initrd_buf;
>>> +	kbuf->bufsz = kbuf->memsz = image->initrd_buf_len;
>>> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
>>> +
>>> +	ret = kexec_add_buffer(kbuf);
>>> +	if (ret)
>>> +		return ret;
>>> +
>>> +	kexec_dprintk("Loaded initrd at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
>>> +		      kbuf->mem, kbuf->bufsz, kbuf->memsz);
>>> +
>>> +	return 0;
>>> +}
>>> +
>>>  /*
>>>   * Free up memory used by kernel, initrd, and command line. This is temporary
>>>   * memory allocation which is not needed any more after these buffers have
>>> -- 
>>> 2.34.1
>>>
>>
> 


