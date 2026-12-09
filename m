Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2375A606A31D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 09:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uiM2av+i;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FpeCxA8Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e+Jgu149lZTJuy9FQFktbY4c8WkwHflGLdzQaBU/oJU=; b=uiM2av+iwFYsSm
	WGPQ9WvqWF6ARGgRSjf0bPQibDz6Roc+PylUACvXYV2tjdAkCqaOhd3FAK1tANL5gsAFoTyKLFgHw
	/Gk+40FleiXMZWejHbwm2ryYtDmYysFaanDcMjrjO9uqbCpBBVaROGLMDAjvnohrlBHIAJJ8Pl0dZ
	p9U7E4Wqri4AH/36yc0aSGr2S72CTsU3Ks/p2f9AmOoe4uycIj041zY90G3W0APcDkNbZidOcYEyM
	ItET5UMkNUN55MGDzGM/j1u9KMmAmsZudp+O5+P2UQPA3S20U+lho0a2maX1BxlN/62oBDRDjwcQT
	BDO+OO8054vDw1CpxuUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEJB-0000000BSOA-3ITo;
	Wed, 09 Dec 2026 09:49:57 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEIk-0000000BSE6-3qxR
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 09:49:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796809768;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e+Jgu149lZTJuy9FQFktbY4c8WkwHflGLdzQaBU/oJU=;
	b=FpeCxA8YoMLRvgf6DCNa3o/6H6FKVg9Nz+tNLw5tQbJ7wP6N51a4jHjvBp4bi3NvFabKQj
	skSA/41J8c+IuY0iTU96x/LO7fTnWGMK8bMjFp9h+Gj5XF3EkUAOJtZzu4MKuJGucKN1yN
	OuGfLHCawFYkdUqisqyotqWiigOFOXU=
X-MC-Rep: binary re single
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-664-aje7VDqnM5KU3lysHz9hxA-1; Wed, 9 Dec 2026 09:49:26 +0000
X-MC-Unique: aje7VDqnM5KU3lysHz9hxA-1
X-Mimecast-MFC-AGG-ID: aje7VDqnM5KU3lysHz9hxA_1796809766
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0ac2d8225so5644255ad.3
        for <kexec@lists.infradead.org>; Wed, 09 Dec 2026 01:49:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809766; x=1797414566;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e+Jgu149lZTJuy9FQFktbY4c8WkwHflGLdzQaBU/oJU=;
        b=MgmmvzU6XYB03kBnVfBIV8eb82YrNaVLWzcxRE0fiaavHm8WSR7a84dQhlgjH4yZdg
         jKw7Lbi7EZsbwMWFC8Kw2vjmhdZP/PmKyeusv4OuMK1w8HGMO2HFJBjtOuiJRqK6RhlV
         fz64cZpMAHy0dqIfsLX88ilTrUWBFaj8C9FFJnWFFttCCtbAMiOVpxFM7wc99OUY4bqb
         Se7w+21GQp0Fm7Src/s1SZMjiCKR90EqxEYSGPM6+kpQ8wtqplXnKKw7ld35zOp6uT7I
         /LPfIcxj6f1XHm1MUuh3IC7axLg/9xRpa5tP9Z0LyUYbHpHJJ3qEm1Fh0WgejrQcF6hQ
         d2kg==
X-Forwarded-Encrypted: i=1; AL+hErE3lF9oHPUx9mrdtnpVJ0ondeSqSp3AjFw+UAsOl4VeUDkVsu/K9lIC2XoHzC/bmwYWbCGELw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFO/twA78DIPjI3Tw5TWRFP2K5XVZllOq/JMJWUd1/+k8MMYFPm
	NWtVdVIhyN1/Zkg4CUoDGisj3VIk5Tw52pHOmqNa6ZZWGtN2QS0M6yji2esIbvdYcW4X0f9xt6R
	UWXF5WDpmsshpUGItpA4AGkCv84uMPEDLWL5hsBfGZybFju5IwJ2cGxZ67CZJxQ==
X-Gm-Gg: AZFdTZd9V/O6S1fFc562WON2Au6AqA+Vf9C91fGRmaaqp8fsNfpB2szG6QofbkIaGom
	B2tgUii2Uue6ugJIoJXapQXabQzVmwhL47HbfwqTj+ErqDbCdtlrTeyA+ilvFetaVwL+ZuApkpq
	DopHKkM+tNO/hgz7qcGTinwYHekYGyvGh8ty5JK+eTIG99pWXc+MFi5Y4U4oS8hiIy8wH+p9rrY
	Fh1GlLX7PtdY1exZFDHHWNabn43jtFp2WO7zxCb8eDHxPQJ1ki7hCedf30lec7VJXuG0Hsw9YXm
	329ck+RO01LOyclrPgPEe0Zdueu9bWARuHCrXRNv6DX+zmK+MRDA/1HhciCb9o/Kbnw+5QnLRBq
	L3ZQ9YZmSdmlnnyhvUv23jJnDv6ClESNqgD8cG1PinWjJ8fk4aZIDSZlTTuTjoCxaA+oWGIdwun
	V2JgXGRJTtlGJa5vzGGKKtv4szqTItJLEpkzpLGT1uP4M=
X-Received: by 2002:a17:903:144b:b0:2e9:5ed2:c394 with SMTP id d9443c01a7336-2f42c596233mr20253015ad.44.1796809765518;
        Wed, 09 Dec 2026 01:49:25 -0800 (PST)
X-Received: by 2002:a17:903:144b:b0:2e9:5ed2:c394 with SMTP id d9443c01a7336-2f42c596233mr20252775ad.44.1796809765011;
        Wed, 09 Dec 2026 01:49:25 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:ceb6:4d13:1e36:63b4:36c0? ([2401:4900:1cc5:ceb6:4d13:1e36:63b4:36c0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c412495sm12630885ad.74.2026.12.09.01.49.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:49:24 -0800 (PST)
Message-ID: <17071821-3202-4010-9e69-11786b35192e@redhat.com>
Date: Wed, 9 Dec 2026 15:19:18 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
To: Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>,
 Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: jOjJlMG7lvpesov5axSXev6yC5yH7KMfYkPEGLAD884_1796809766
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_014931_097750_C180A71B 
X-CRM114-Status: GOOD (  27.42  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 09/12/26 8:29 am, Chris Down wrote:
> early_memtest() writes its patterns over the free ranges in memblock.
> After a KHO kexec that isn't safe, because the memory that the previous
> kernel preserved is not reserved in memblock until kho_memory_init(),
> and the architectures that support KHO call early_memtest() from
> setup_arch(), long before that. So with memtest= on the command line,
> the preserved memory is overwritten before KHO has read any of it.
> 
> For example, on a 4G x86-64 guest, preserving a memfd through LUO and
> then kexecing with memtest=1 gives:
> 
>     KHO: found kexec handover data.
>     early_memtest: # of tests: 1
>       0x0000000000100000 - 0x00000000ad800000 pattern 0000000000000000
>       [...]
>       0x000000013b400000 - 0x0000000140000000 pattern 0000000000000000
>     KHO: failed to get preserved memory map
>     WARNING: kernel/liveupdate/kexec_handover.c:1927 at kho_memory_init_early+0x53/0x170, CPU#0: swapper/0
>     BUG: kernel NULL pointer dereference, address: 0000000000000000
The panic quoted in the changelog is a latent NULL deref in KHO's
error path, not a direct memtest fault. kho_memory_init_early() leaves
kho_bootmem == NULL while kho_bootmem_cnt is non-zero on its err path;
free_area_init() then calls kho_bootmem_overlap(), which dereferences
kho_bootmem[i].

So, clearing kho_bootmem_cnt in the KHO error path is the right fix. A
NULL check in kho_bootmem_overlap() alone is not enough because it
leaves a stale count behind.


>     RIP: 0010:kho_bootmem_overlap+0x27/0x60
>     Kernel panic - not syncing: Attempted to kill the idle task!
> 
> One doesn't have to ask for a memory test across a live update to get
> here, since kexec --reuse-cmdline carries memtest= over from the running
> kernel.
> 
> To fix this, let's skip the test on a KHO boot.
> 
> Fixes: d59f43b57480 ("memblock: add support for scratch memory")
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/admin-guide/kernel-parameters.txt |  3 +++
>  mm/memtest.c                                    | 10 ++++++++++
>  2 files changed, 13 insertions(+)
> 
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index 0b3c140babd9..7159a96b81ed 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -4054,6 +4054,9 @@ Kernel parameters
>  			fills the memory with this pattern, validates
>  			memory contents and reserves bad memory
>  			regions that are detected.
> +			Memtest is skipped after a KHO kexec, because
> +			it would overwrite the memory that the previous
> +			kernel preserved.
>  
>  	mem_encrypt=	[X86-64] AMD Secure Memory Encryption (SME) control
>  			Valid arguments: on, off
> diff --git a/mm/memtest.c b/mm/memtest.c
> index 520d41534cfa..1bdee49451bb 100644
> --- a/mm/memtest.c
> +++ b/mm/memtest.c
> @@ -2,6 +2,7 @@
>  #include <linux/kernel.h>
>  #include <linux/types.h>
>  #include <linux/init.h>
> +#include <linux/kexec_handover.h>
>  #include <linux/memblock.h>
>  #include <linux/seq_file.h>
>  
> @@ -114,6 +115,15 @@ void __init early_memtest(phys_addr_t start, phys_addr_t end)
>  	if (!memtest_pattern)
>  		return;
>  
> +	/*
> +	 * Memory that the previous kernel preserved is not reserved in memblock
> +	 * until kho_memory_init(), so it is still in the free ranges here.
> +	 */
> +	if (is_kho_boot()) {
> +		pr_warn("early_memtest: skipped on a KHO boot\n");
> +		return;
> +	}
> +
>  	pr_info("early_memtest: # of tests: %u\n", memtest_pattern);
>  	for (i = memtest_pattern-1; i < UINT_MAX; --i) {
>  		idx = i % ARRAY_SIZE(patterns);
> 
> base-commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2

-- 
Regards,
Mukesh Pilaniya


