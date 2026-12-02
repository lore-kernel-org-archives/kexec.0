Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6A7606A323
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 08:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vTYQb/Ev;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNK7pq0M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1IpYluGAPNKH+NZrwWEbTgwstlqUmj2L/Ys67fAlJjg=; b=vTYQb/EvO1frf0
	X2I5AvKEm8Y9P0WSQnd8t98DSWf8iV4c/fat9T2hd3TSvyIOx37ZmW0duIPK2L4YB68MLp+Kw/Bni
	L+tIUuGO8WwOs6C86J8VGCW91vohUpnoB9nst0eD7hsqfollwOWPJU2yihXA/suNk6GmUL9XxBuOf
	DMTeDFjIVzqsJAg6Lrr5y4kPSDuV7CXJgyd9jTgbnkZf1RYvWq6NY4wQyJswqcGRl5KgOwFyr3snV
	5a3/ukLUAhf9xEsFXoifU/ccupuoHTamcJsMeVK8NExk+lCidpjZDB+bEeVG7Q45Ukd7NO2t2MMUw
	jfFhHB4h5XID6DxuEGNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfnD-0000000Afh8-2HwN;
	Wed, 02 Dec 2026 08:34:23 +0000
Received: from mail-pi2-x0a.google.com ([2607:f8b0:4864:3a::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfnA-0000000Afg1-26gn
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 08:34:22 +0000
Received: by mail-pi2-x0a.google.com with SMTP id 41be03b00d2f7-cd697a57d7eso3720831a12.0
        for <kexec@lists.infradead.org>; Wed, 02 Dec 2026 00:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200459; x=1796805259; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1IpYluGAPNKH+NZrwWEbTgwstlqUmj2L/Ys67fAlJjg=;
        b=FNK7pq0McMb0qRQ8WUqvMCNcNVAG+BH4nX3IK8LIL/hVdx7NC+X2F0/OPglcKHAU0n
         PYqk6IybeXnDcZWq9we9bV3TezggJleaBWk2YcYlb5EQLjpb3YlImY7agkb0hKD6mhwF
         6q2rtymJUEcoSDvT5CWcXd19HWJK2w1DdK7sZ5A23AcPCtH6rMQgHBYHH2XRzuJSHAZO
         qiFwB9zwMTaLCCis1rNwGaR6WgHdtPQzZ1UHQPn+NWjRMTsl/6ukZwzanLwxx6fe9cKe
         xWAoF6/fV/NN8QyLhtx1n1zbtOOtmBFGClnt632WnHQKgc/emkmTLDvE2+oNHUNikkgu
         2HqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200459; x=1796805259;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1IpYluGAPNKH+NZrwWEbTgwstlqUmj2L/Ys67fAlJjg=;
        b=DRuP+IhjNxz2CHzJaebtLsQYOon6v+kNeB1jxKQp7/5gRepJ0uNgZPO8iJ9DQbWSoI
         xO8tAN0gvK7hVLulDJ1mprV2TF0eDB5HDHo9kxtXNBApyKLxjvzmpGwcCFGhnDMlehIN
         De96bmTT6eqaLUoTFbS5W2I3n5p4CkrTcyPDXVzWMTYjoV3WTVnaLqh4/WOYNknKQyQK
         pSkyIGaZpFCF3Z1am56woV8E7tkN2z1/pk2P238175js9XTMWeux12IMCA8RvvqiPFA2
         5KDlx2E0Y4lCfH9J/2Ih1ftS9NbEyvT0iH/LiN8waYIdRhD3v7xkka9Zb+dJq3XbxSWn
         9PBw==
X-Forwarded-Encrypted: i=1; AL+hErHzJmpZCW6LzE52dO5gl+rffsi+zBaOVSLdvkqvKAf3ZqNCFazXs2XivN7KMpF/MJ0TJDA9NA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8m9mXQuGEGpyRudthDM4e0GDNkbM7xytGxe7cw3XxEVmXxbU6m
	jBZpHJtNJnDBcqyTg0zhqsd1R4vEHNePQfkg1rnS+Y57Sqf0wTdHz71+
X-Gm-Gg: AZFdTZeSot6vI6SOdv7LH/4XPyZoVSY4D1ckoCm9Iy3jx+DpI1LieZKa6D6df9E9xlY
	MjA7bNmCtHPsCd9tTrGzP49DMGoHdlK4SKxHc9I9niOE+Khk7KoH6eEgvj2cXVO0/hixLqarc/h
	h5sbvX+e3aZJ6vtR1UvMgNy/6zBo9DbZ3P1ZFMNJl6I5vBaR5vRefLunpUM6/Om1d4YVQuD+7F8
	VngJ2TArFm4iN+rCn/+6yhMEazJ0+3rTFlOSaXUxCJIoAe91gQqZb9ZptuoaIMpLlseZPWUPpJy
	nKiQJJNdX7gdnVAWl5bZfI/j3/iMKqdYQoLs0EIMe0HKUZIbaJPoV/7cp1Y1Nf640EiEqx2MrNz
	fxlXR/EUo0TswatpdS0LbLdMSa9pY7M3wWNQMdZ3Z55h68JDTYpXUc8iUAhfeC4461NJXFUW1yV
	C73YAoOL+JSB27HDXbOadurxDWjAA9oQm0sYx/mAfmBI//u3mBA+sUqdXVz/YAlQ5ju7EUbHFY3
	2HQwQGHYUDo++goafj1Xr30Ay820POtO3g+CxxiIY0d4qum525AFFP/CSz99VQHTUTII+QwuKeE
	SaLWhNDPTDRUPezwDRzD0VzWpUYkRZEQjZ8=
X-Received: by 2002:a05:6a00:4518:b0:89e:f2d2:1eab with SMTP id d2e1a72fcca58-8c87cf2a12amr34923018b3a.42.1796200459233;
        Wed, 02 Dec 2026 00:34:19 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c219sm21458569b3a.18.2026.12.02.00.34.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:34:18 -0800 (PST)
Message-ID: <fb9d1bde-a3a1-4479-b296-5a2dafc45669@gmail.com>
Date: Wed, 2 Dec 2026 16:34:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 7/8] of: reserved_mem: mark /reserved-memory entries
 with MEMBLOCK_NODUMP
To: sashiko-reviews@lists.linux.dev, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev,
 rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com,
 pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com,
 ruanjinjie@huawei.com, devicetree@vger.kernel.org,
 kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
References: <20261127090723.741253-1-chenwandun1@gmail.com>
 <20261127090723.741253-8-chenwandun1@gmail.com>
 <sashiko-outbox-238578@kernel.org>
Content-Language: en-US
From: Wandun <chenwandun1@gmail.com>
In-Reply-To: <sashiko-outbox-238578@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_003420_571289_19EAE1D3 
X-CRM114-Status: GOOD (  34.51  )
X-Spam-Score: -1.7 (-)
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/28/26 17:15, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] of: reserved_mem: sub-page memblock split in
>   fdt_mark_reserve_mem_nodump()
> - [Medium] of: reserved_mem: early nodump split in
>   unflatten_device_tree() before kasan
> --
> 
> commit 47a5a6000f1f57782ed8a71e5ff4a13ee231c6bd
> Author: Wandun Chen <chenwandun@lixiang.com>
> 
> of: reserved_mem: mark /reserved-memory entries with MEMBLOCK_NODUMP
> 
> This commit adds fdt_mark_reserve_mem_nodump() and calls it from
> unflatten_device_tree() to mark page-clamped non-dumpable
> /reserved-memory regions with MEMBLOCK_NODUMP.
> 
> Link: https://sashiko.dev/#/message/sashiko-outbox-181183@kernel.org [1]
> 
>> diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
>> index a58efdcbac7f1..f3a766310d119 100644
>> --- a/drivers/of/fdt.c
>> +++ b/drivers/of/fdt.c
>> @@ -1283,6 +1283,8 @@ void __init unflatten_device_tree(void)
>>  {
>>  	void *fdt = initial_boot_params;
>>  
>> +	fdt_mark_reserve_mem_nodump();
>> +
>>  	/* Populate an empty root node when bootloader doesn't provide one */
>>  	if (!fdt) {
>>  		fdt = (void *) __dtb_empty_root_begin;
> 
> [Severity: Medium]
> Does calling fdt_mark_reserve_mem_nodump() in unflatten_device_tree()
> split memblock.memory too early for kasan_init() and kvm_hyp_reserve()?
> 
> Mapped (!no-map) reserved-memory regions were previously only recorded in
> memblock.reserved, keeping memblock.memory contiguous.  Splitting
> memblock.memory with MEMBLOCK_NODUMP at PAGE_SIZE boundaries before the
> rest of setup_arch() causes for_each_mem_range() and
> for_each_mem_region() to iterate over the split ranges separately.
> 
> On arm64 and loongarch, when a mapped non-dumpable region boundary is
> PAGE_SIZE-aligned but not aligned to PAGE_SIZE << KASAN_SHADOW_SCALE_SHIFT
> (e.g. 32 KiB or 64 KiB on 4 KiB pages), the two adjacent regions share a
> KASAN shadow page.  Because kasan_pte_populate() checks pte_none() only in
> its do-while loop condition after the first iteration, the second region
> allocates a duplicate shadow page, overwrites the PTE, and leaks the first
> page:

This leak is pre-existing: nomap markings already split memblock.memory
the same way and trigger this today. This patch only adds one more source
of split points.

> 
> arch/arm64/mm/kasan_init.c:kasan_pte_populate() {
>     ...
> 	do {
> 		phys_addr_t page_phys = early ?
> 				__pa_symbol(kasan_early_shadow_page)
> 					: kasan_alloc_raw_page(node);
> 		if (!early)
> 			memset(__va(page_phys), KASAN_SHADOW_INIT, PAGE_SIZE);
> 		next = addr + PAGE_SIZE;
> 		__set_pte(ptep, pfn_pte(__phys_to_pfn(page_phys), PAGE_KERNEL));
> 	} while (ptep++, addr = next, addr != end && pte_none(__ptep_get(ptep)));
> }
> 
> On riscv, splitting 16 MiB physical ranges before kasan_init() prevents
> kasan_populate_pmd() from mapping a full 2 MiB shadow PMD, falling back to
> 4 KiB PTEs. 

Same here: nomap regions already cause this today.

 On arm64 with pKVM, splitting memblock.memory before
> bootmem_init() -> kvm_hyp_reserve() consumes extra slots in the fixed
> 128-entry hyp_memory[] array and increases per-region hypervisor
> page-table and vmemmap reservations.

Agreed, and to me this is the most serious of the three points.


All three points introduced by this patch will be fixed in v11 by
moving the call to an early_initcall.

The marking is done from an early_initcall instead of from
unflatten_device_tree(), so the boot-time memblock walkers (KASAN,
pKVM on arm64) use the unsplit memblock ranges.

The main reason to use early_initcall() instead of any other initcalls
is that some driver initcalls can trigger updates to memblock.memory
that may race with fdt_mark_reserve_mem_nodump(), which does not take
a lock. For example, virtio_mem can queue work during probe to add guest
memory to memblock.memory. Therefore, run fdt_mark_reserve_mem_nodump()
as early as possible in the initcall sequence.

> 
> [ ... ]
> 
>> diff --git a/drivers/of/of_reserved_mem.c b/drivers/of/of_reserved_mem.c
>> index a5cd8c2fffc35..cef444d4c1a38 100644
>> --- a/drivers/of/of_reserved_mem.c
>> +++ b/drivers/of/of_reserved_mem.c
>> @@ -610,6 +610,36 @@ static void __init fdt_init_reserved_mem_node(unsigned long node, const char *un
>>  	reserved_mem_count++;
>>  }
>>  
>> +void __init fdt_mark_reserve_mem_nodump(void)
>> +{
>> +	struct reserved_mem *rmem;
>> +	int i;
>> +
>> +	if (!IS_ENABLED(CONFIG_CRASH_DUMP))
>> +		return;
>> +
>> +	if (!IS_ENABLED(CONFIG_KEXEC_FILE) && !IS_ENABLED(CONFIG_CRASH_HOTPLUG))
>> +		return;
>> +
>> +	if (reserved_mem_reserve_failed)
>> +		return;
>> +
>> +	for (i = 0; i < reserved_mem_count; i++) {
>> +		phys_addr_t base, end;
>> +
>> +		rmem = &reserved_mem[i];
>> +		if (!rmem->size || rmem->dumpable)
>> +			continue;
>> +
>> +		base = round_up(rmem->base, PAGE_SIZE);
>> +		end = round_down(rmem->base + rmem->size, PAGE_SIZE);
>> +		if (base >= end)
>> +			continue;
>> +
>> +		memblock_mark_nodump(base, end - base);
>> +	}
>> +}
> 
> [Severity: High]
> Can clamping each region to PAGE_SIZE here leave sub-page fragments in
> memblock.memory when a no-map region or an adjacent region is not
> page-aligned?
> 
> During fdt_scan_reserved_mem(), no-map regions are marked with
> MEMBLOCK_NOMAP in memblock.memory at byte granularity (for example,
> cont_splash_mem in arch/arm64/boot/dts/exynos/exynos2200-g0s.dts has size
> 0x9a3f80, and 4 KiB-aligned no-map regions are unaligned under 16 KiB or
> 64 KiB PAGE_SIZE).  Because fdt_mark_reserve_mem_nodump() does not skip
> MEMBLOCK_NOMAP regions, calling memblock_mark_nodump(base, end - base) on
> the page-clamped interior range gives [base, end) flags
> MEMBLOCK_NOMAP | MEMBLOCK_NODUMP while leaving the unaligned head
> [rmem->base, base) and tail [end, rmem->base + rmem->size) as sub-page
> regions with only MEMBLOCK_NOMAP.
> 
> Similarly, if a mapped non-dumpable region abuts an unaligned no-map
> region, clamping inward to PAGE_SIZE leaves a sub-page MEMBLOCK_NONE
> fragment between the two regions; and if two adjacent non-dumpable regions
> meet at a sub-page boundary, clamping each entry before coalescing leaves
> their shared page unmarked.
> 
> On riscv, init_resources() converts every memblock.memory region
> (including MEMBLOCK_NOMAP) using PFN_UP for start and PFN_DOWN - 1 for
> end:
> 
> arch/riscv/kernel/setup.c:init_resources() {
>     ...
> 	for_each_mem_region(region) {
> 		res = &mem_res[res_idx--];
> 		non_resv_res++;
> 
> 		if (unlikely(memblock_is_nomap(region))) {
> 			res->name = "Reserved";
> 			res->flags = IORESOURCE_MEM | IORESOURCE_EXCLUSIVE;
> 		} else {
> 			res->name = "System RAM";
> 			res->flags = IORESOURCE_SYSTEM_RAM | IORESOURCE_BUSY;
> 		}
> 
> 		res->start = __pfn_to_phys(memblock_region_memory_base_pfn(region));
> 		res->end = __pfn_to_phys(memblock_region_memory_end_pfn(region)) - 1;
> 
> 		ret = add_resource(&iomem_resource, res);
> 		if (ret < 0)
> 			goto error;
> 	}
>     ...
> }
> 
> Any sub-page fragment produces res->start > res->end, which fails
> add_resource() and tears down iomem_resource.  On arm64 and loongarch, a
> sub-page MEMBLOCK_NONE fragment likewise produces res->start > res->end in
> request_standard_resources() / resource_init(), and an unaligned no-map
> region split by MEMBLOCK_NODUMP is broken into multiple reserved entries
> in /proc/iomem.
> 

Same here, also a pre existing issue, and will also be fixed by moving
fdt_mark_reserve_mem_nodump to early_initcall.

For riscv, I have already sent a separate patch to fix it.

https://lore.kernel.org/linux-riscv/20261130124221.2500317-1-chenwandun1@gmail.com/


Thanks,
Wandun


> Since crash_should_skip_region() already skips MEMBLOCK_NOMAP regions,
> skipping no-map entries and coalescing adjacent non-dumpable ranges before
> clamping to page boundaries would avoid creating sub-page MEMBLOCK_NOMAP
> splits and unmarked shared pages.
> 


