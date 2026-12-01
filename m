Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7BA606A31A
	for <kexec@archiver.kernel.org>; Tue,  1 Dec 2026 04:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sNtWiIga;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=nGIE7Bug;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pn/IdAei
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hJ6nEhLrNfJKTHcm7mRk0fizV0CdFlNbnpstq9jsqok=; b=sNtWiIga9QxZlv
	KSDVj26UQxdU664glZz4Oxls3l0iCNRfNkr8rEzicpgl9icGrHgrDFJ1XCUigbkmVtt1eRxxU/xc2
	iRBZjK64X3XCRV7VcoEPah9i9SVf1sFhOF6QKdlASt5nnHIUsgbIahk+wpoZJ4wx2FRomb74hWbqY
	f3aH+SRHEVGbPchmHs7isxqCO8OrNs8d3hAQGZYLuG1thFjWjX0c5pOzDVzA3P3rCEXoK2dk/VDmM
	9XTpijY40k/ZcAuuVlSpe4xUFKEiXNjQAeUTlvku7h803a77CH9K8usgiRcdilaS5jU8GizSjXIF6
	DP5V/IP1rs8HzwWMdY8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFKi-00000006Vck-3YZq;
	Tue, 01 Dec 2026 04:19:12 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFKh-00000006VcO-0oky
	for kexec@bombadil.infradead.org;
	Tue, 01 Dec 2026 04:19:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=hJ6nEhLrNfJKTHcm7mRk0fizV0CdFlNbnpstq9jsqok=; b=nGIE7BugvHvcXzAbOLNCqKG7T6
	PEthRWG82KeFiC+abquP4xvUA9Vkt+TGxKb88bcQRWbTnUJAWbmp+/zFFINA6hltcUOqs5oyZ+Rfb
	HJYIaO0Rq0ZSyH5GYgy59VTZw19AbWrf8DGHgq/vwgsZJyqNCQlvJoT+v5GhbUbPY/XmbysALa/VV
	lIRZqKuPjd4jFATKP2UTSGPi9+sJDLDkMQBF0Z20RGG2MdiyWQMLCsRkZMdGW/qjQ5NnAhwocf615
	iiagFD0MAXMEJIsLoh9pmNOV0joJFswpQGlXFeRm6wyMcSd9bPaWevZKU/XCyW//I6YtYMNAPjyLs
	ejyW7tQw==;
Received: from mail-pj2-x07.google.com ([2607:f8b0:4864:39::7])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYELD-0000000Ab7R-0eiF
	for kexec@lists.infradead.org;
	Tue, 01 Dec 2026 03:15:42 +0000
Received: by mail-pj2-x07.google.com with SMTP id 98e67ed59e1d1-3b40283c001so2528717a91.0
        for <kexec@lists.infradead.org>; Mon, 30 Nov 2026 19:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796094936; x=1796699736; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hJ6nEhLrNfJKTHcm7mRk0fizV0CdFlNbnpstq9jsqok=;
        b=Pn/IdAeiTfboULDQs6WlQ+wADe2JO1I1KLMfXvFaFK2igRImnq26ZUPnt2HCDmjADV
         eFVaDSdk2xosnyr3JRkpX53wiDMoy2LqkgC16giYbT1ZlNT7/VRZ48CzHg3vxVi7xqRS
         QBDRlRWkczPCHESZRQKnpjFstCGnDXbMpkKsYGJjyASO+jKuekRLLnJJ8qchFAK0iZV/
         PY1Gl4I/iPgeeSIFfbIbl1Z7U+2WynABInGlwO/cmTlRp8rlAVQraOaQ5rzLBdWL4obd
         kEv3ahKC+lsDpwORfT3zE1oczRYqdbYbHGC3AhqJmLG4q2RN/5f9aaoadz9kRCApcm8K
         Cqxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094936; x=1796699736;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJ6nEhLrNfJKTHcm7mRk0fizV0CdFlNbnpstq9jsqok=;
        b=hNbhusIVLfuJj5/f8oMSBiSJhX3JgkqKc0ZuvKQwv69fsrHIZ5zDKPElx535I5GYG1
         sslX+gQwU3ZCQ//boQAABsHdfh6Ubx9/yXX1QpdfyK2fim6VwrGzVTRj+df/YYbHnimq
         KnWHzTzGEDBkTXIsmrTkklJL7lneov8IL4sofDpMAb3TW5MT7sMrG0hCpt0JEteWdWZV
         dgIG26AYLZ1WHajlf3TJv09QKROFVGnDGxGcZZqOcECuDORNfPb8NlSAx/dfeVUIMqg/
         1kHTCzFXBpImXLmyV/eJ+PcqartMybuLZAdGpe8iLC6akSp/IEE0yGN55dmgQHyX9yIf
         Gf2Q==
X-Forwarded-Encrypted: i=1; AL+hErFib6ajDqzEAJUSgYkiz5Z4eXKAMU8R9dwRqH+keTfnbwku4pk/RItrveK2Ccf32CXJBj6Img==@lists.infradead.org
X-Gm-Message-State: APuU4Z+KMdA5Sz1VDNa7YUKLTzyClXkL6et5mofm0GO0K5uMcFdn6TqX
	oz9BpOurIOKB34Dm16+ouxLBz4ugSosp6+BBqVHQ1xqfAvmIUYLSvys/
X-Gm-Gg: AZFdTZcGOdzI3geqc99vXOKBeeR7Fj9ZBWIyCHzByOomxzTIP7acIHwinIWr1vLqemJ
	NIjwN6zE9E/44dA8GGz16/TALUtcCNokv5X46iV+uJJMmb/IAYYtSCRspnspXLja1XGPAGsJeTd
	YkBZ2qV2pwQfrTLt9eEUIvHJV3pNczBwx587MJr27GEChMdvXdPNjpy8YnF7enKZFdQWBEoScDj
	6Cf26OIhxIrZpbyBBIWg+bW72G94F4AQNmsPCVCJx+OSofhvTjx1+w+Qj6Ahov4+t04vMez1coh
	pnLcyuafsWOeWK5wvP4/V419YJchpvwsDwnPi6CRe2YgisvM0b7IwP3et3RGF+RaSuaFswwZUX8
	TxVqglOjJFVEEivazVa8dCECdVaPogRFRqJ9kr247oD8DHsSrwYQLKRhtFbtTPk2/332jm1Ncht
	gPM9GfzWhgvBEgv8xAwReYMgE9XZkGZyYmhKwy1ONGVi+pMgqFSEGqBu1Y1ipN4eqZ6baC3/yDv
	7evNdosYsrAJ2tkktsWXjyX2NwF2LDKXx8X5ulKMR2nSpx0aGdoKrfwday6Nxag9o+cis6AiZzb
	u953tLEaGTDTIs90P4XfZ+EaOKcTzZolmFYGpSvp5jP5yB33yWnmvQcR
X-Received: by 2002:a17:90b:2688:b0:3b3:b71e:b2e7 with SMTP id 98e67ed59e1d1-3b41c92a209mr33874208a91.36.1796094935870;
        Mon, 30 Nov 2026 19:15:35 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm39559765a91.5.2026.11.30.19.15.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:15:34 -0800 (PST)
Message-ID: <982984d2-11ab-44a1-a91c-09bed3ac2b83@gmail.com>
Date: Tue, 1 Dec 2026 11:15:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 3/8] crash_core: serialize crash header preparation
 against hotplug
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com,
 pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 loongarch@lists.linux.dev, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org,
 iommu@lists.linux.dev, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev,
 rppt@kernel.org, m.szyprowski@samsung.com
References: <20261127090723.741253-1-chenwandun1@gmail.com>
 <20261127090723.741253-4-chenwandun1@gmail.com>
 <6448a512-9c1a-441b-a8b8-7bf654e8b2a5@huawei.com>
Content-Language: en-US
From: Wandun <chenwandun1@gmail.com>
In-Reply-To: <6448a512-9c1a-441b-a8b8-7bf654e8b2a5@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_031539_510613_FFB2F234 
X-CRM114-Status: GOOD (  19.17  )
X-Spam-Score: 0.1 (/)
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



On 11/28/26 10:03, Jinjie Ruan wrote:
> 
> 
> 在 2026/11/27 17:07, Wandun Chen 写道:
>> From: Wandun Chen <chenwandun@lixiang.com>
>>
>> crash_prepare_headers() counts memory ranges before populating the
>> allocated crash_mem array. The weak implementation used by ARM64,
>> RISC-V and LoongArch walks memblock.memory, while x86 performs the
>> same two-pass operation over system RAM resources. Concurrent memory
>> hotplug can change range source between the two walks and make the
>> populate pass overflow cmem->ranges.
>>
>> Take device_hotplug_lock when preparing crash headers during
>> kexec_file_load(). The x86/riscv memory hotplug path already takes
>> device_hotplug_lock, so call __crash_prepare_headers() directly
>> to avoid recursive locking.
>>
>> Sashiko reported this issue in [1].
>>
>> Fixes: 3751e728cef2 ("arm64: kexec_file: add crash dump support")
>> Fixes: 1bcca8620a91 ("LoongArch: Add crash dump support for kexec_file")
>> Fixes: 8acea455fafa ("RISC-V: Support for kexec_file on panic")
>> Fixes: dd5f726076cc ("kexec: support for kexec on panic using new system call")
>> Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
>> Link: https://sashiko.dev/#/message/20260806101002.1F84E1F000E9@smtp.kernel.org [1]
>> Acked-by: Baoquan He <baoquan.he@linux.dev>
>> ---
>>  arch/riscv/kernel/crash.c  |  2 +-
>>  arch/x86/kernel/crash.c    |  2 +-
>>  include/linux/crash_core.h |  2 ++
>>  kernel/crash_core.c        | 17 +++++++++++++++--
>>  4 files changed, 19 insertions(+), 4 deletions(-)
>>
>> diff --git a/arch/riscv/kernel/crash.c b/arch/riscv/kernel/crash.c
>> index fe5a4b306aae..ac8df2edf2a7 100644
>> --- a/arch/riscv/kernel/crash.c
>> +++ b/arch/riscv/kernel/crash.c
>> @@ -70,7 +70,7 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
>>  	 * Create the new elfcorehdr reflecting the changes to CPU and/or
>>  	 * memory resources.
>>  	 */
>> -	if (crash_prepare_headers(true, &elfbuf, &elfsz, NULL)) {
>> +	if (__crash_prepare_headers(true, &elfbuf, &elfsz, NULL)) {
>>  		pr_err("unable to create new elfcorehdr");
>>  		goto out;
>>  	}
>> diff --git a/arch/x86/kernel/crash.c b/arch/x86/kernel/crash.c
>> index e6f23933a6df..bef008a0cb22 100644
>> --- a/arch/x86/kernel/crash.c
>> +++ b/arch/x86/kernel/crash.c
>> @@ -465,7 +465,7 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
>>  	 * Create the new elfcorehdr reflecting the changes to CPU and/or
>>  	 * memory resources.
>>  	 */
>> -	if (crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, NULL)) {
>> +	if (__crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, NULL)) {
>>  		pr_err("unable to create new elfcorehdr");
>>  		goto out;
>>  	}
>> diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
>> index bc087124cd78..28e7a81cf263 100644
>> --- a/include/linux/crash_core.h
>> +++ b/include/linux/crash_core.h
>> @@ -61,6 +61,8 @@ extern int crash_prepare_elf64_headers(struct crash_mem *mem, int need_kernel_ma
>>  				       void **addr, unsigned long *sz);
>>  extern int crash_prepare_headers(int need_kernel_map, void **addr,
>>  				 unsigned long *sz, unsigned long *nr_mem_ranges);
>> +int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
>> +			    unsigned long *nr_mem_ranges);
>>  extern int crash_exclude_core_ranges(struct crash_mem **cmem);
>>  
>>  struct kimage;
>> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
>> index faa0f22dbb41..8a861a946e26 100644
>> --- a/kernel/crash_core.c
>> +++ b/kernel/crash_core.c
>> @@ -16,6 +16,7 @@
>>  #include <linux/mm.h>
>>  #include <linux/cpuhotplug.h>
>>  #include <linux/memblock.h>
>> +#include <linux/device.h>
>>  #include <linux/kmemleak.h>
>>  #include <linux/crash_core.h>
>>  #include <linux/reboot.h>
> 
> The order of the header files is completely messed up now.

The include block was already unordered before this patch. To keep the
fix focused, in v11 I will only place the new <linux/device.h> include
in a proper position.

Thanks,
Wandun

> 
>> @@ -344,8 +345,8 @@ int crash_exclude_core_ranges(struct crash_mem **cmem)
>>  	return 0;
>>  }
>>  
>> -int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
>> -			  unsigned long *nr_mem_ranges)
>> +int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
>> +			    unsigned long *nr_mem_ranges)
>>  {
>>  	unsigned int max_nr_ranges;
>>  	struct crash_mem *cmem;
>> @@ -382,6 +383,18 @@ int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
>>  	return ret;
>>  }
>>  
>> +int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
>> +			  unsigned long *nr_mem_ranges)
>> +{
>> +	int ret;
>> +
>> +	lock_device_hotplug();
>> +	ret = __crash_prepare_headers(need_kernel_map, addr, sz, nr_mem_ranges);
>> +	unlock_device_hotplug();
>> +
>> +	return ret;
> 
> otherwise, LGTM
> Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
> 
>> +}
>> +
>>  /**
>>   * crash_exclude_mem_range - exclude a mem range for existing ranges
>>   * @mem: mem->range contains an array of ranges sorted in ascending order
> 


