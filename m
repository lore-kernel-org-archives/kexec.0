Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963DE606A32D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 01:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zz3GqWPp;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sLr0soQZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jVDtkb7a4CVWGds35KhVWDQbJZxoHLBfrDtWEmsp4XE=; b=zz3GqWPpocUsUaJCkUQjVDHqVV
	qbPVUxWkbEhygXM18tLUhR2wh1W8IQElYlOiJvWHrg8IS8gDHsDg95GCd0ddEdtGnXexeMK5og2xu
	1NXlsbWf1rimWjKsHk99GZzgUISYD/gUBsI7xz1W/L1HZLnkehhKjPKdC2GW+VQSqThtvGtpGXmz0
	MjwdmfAV/fJke7U7bsLVzI0R/a23H/HmfBXBaFRoklAeYKVAc2+htPFiBBWgY0W+T3pvJpXpKxQY9
	cFlaY7WkC6ULQxAC/WNuI5GbehuBbqdemEl8fUYTftmyhuESUeZwuJDDVX8G0GhFc5HBIx7Tum9BJ
	4eIoiNiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xak2D-00000007vH3-15OP;
	Tue, 08 Dec 2026 01:30:25 +0000
Received: from out-59.mta1.migadu.com ([2001:41d0:203:375::3b] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xak28-00000007vG8-45Dk
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 01:30:22 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=vY9m3de56X1Q9b3EuKq2NbiMai/An2BqlFZBYOQbHI0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796693417; v=1; x=1797298217;
 b=sLr0soQZINBylSqguLYXlNWIOa2I/P3Ww6YrHBygq2fgvStY+gkdk/31hJZPRqr0RGB6qys5
 PMD9uOzG2705B+yy8jhwkhyZRnS8/STdDi8AzJzviORbGUP9eTtTO1tnJn2PPwPb0OgwODTOO3D
 YeFr/7FMagboKAt6gQ5tKmwg=
X-Envelope-To: kexec@lists.infradead.org
Received: by mta10.migadu.com with ESMTPS id c669eb61d81e7339;
	Tue, 08 Dec 2026 01:30:15 +0000
X-Mizu-Trace-ID: c669eb61d81e7339
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 09:30:04 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] x86/crash: Reserve crashkernel=size@offset at
 1M-aligned offsets again
Message-ID: <axddnIkRAqLNROH-@fedora>
References: <cover.1796675686.git.chris@chrisdown.name>
 <6bb98c3aebf7c7fe676f688283f05a595ee3ebea.1796675686.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6bb98c3aebf7c7fe676f688283f05a595ee3ebea.1796675686.git.chris@chrisdown.name>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_173021_156090_E7B3505B 
X-CRM114-Status: GOOD (  31.87  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/07/26 at 12:35pm, Chris Down wrote:
> Since x86 moved to the generic crashkernel reservation code in v6.7,
> crashkernel=size@offset fails for any offset that isn't a multiple of
> 16M. For example, on a 4G x86-64 guest booted with nokaslr, where we
> easily have over 1G of free memory:
> 
>     crashkernel=256M@1000M
>     crashkernel reservation failed - memory is in use.
> 
>     crashkernel=256M@1024M
>     crashkernel reserved: 0x0000000040000000 - 0x0000000050000000 (256 MB)
> 
> As you can see, the messaging we give to users here is a bit janky too,
> that's fixed in the next patch.
> 
> The bug likely went unnoticed since the usual offsets are multiples of
> 16M, but nevertheless this means that a command line that worked up to
> v6.6 may have silently stopped working.
> 
> For context, I ran into this in practice when testing kexec/KHO code,
> and was rather bemused by the error given (which is also improved in the
> following two patches).

Wondering if above paragraph should be put into cover letter or
somewhere else.

The patch is good though, it adds back a corner case of the fixed base
behaviour. I am also thinking if only patch 2 is good enough to unify
the behaviour on all ARCH-es, but not specialize one on x86_64. Anyway,
I don't oppose patch 1, and will see if there's convincing reason added
to make it necessary.

Thanks for the fix.

> 
> To fix this, let's add CRASH_FIXED_BASE_ALIGN. This is the alignment
> reserve_crashkernel_generic() asks for when the user gives an offset,
> and it defaults to CRASH_ALIGN, so other architectures are unaffected.
> x86 sets it to 1M, which restores the pre-v6.7 behaviour.
> 
> Fixes: 9c08a2a139fe ("x86: kdump: use generic interface to simplify crashkernel reservation code")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  arch/x86/include/asm/crash_reserve.h | 2 ++
>  include/linux/crash_reserve.h        | 3 +++
>  kernel/crash_reserve.c               | 4 +++-
>  3 files changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/include/asm/crash_reserve.h b/arch/x86/include/asm/crash_reserve.h
> index 047f638a766d..b5dafc771325 100644
> --- a/arch/x86/include/asm/crash_reserve.h
> +++ b/arch/x86/include/asm/crash_reserve.h
> @@ -5,6 +5,8 @@
>  /* 16M alignment for crash kernel regions */
>  #define CRASH_ALIGN             SZ_16M
>  
> +#define CRASH_FIXED_BASE_ALIGN  SZ_1M
> +
>  /*
>   * Keep the crash kernel below this limit.
>   *
> diff --git a/include/linux/crash_reserve.h b/include/linux/crash_reserve.h
> index 30864d90d7f5..5c8cce363147 100644
> --- a/include/linux/crash_reserve.h
> +++ b/include/linux/crash_reserve.h
> @@ -46,6 +46,9 @@ static inline bool arch_add_crash_res_to_iomem(void)
>  #ifndef CRASH_ALIGN
>  #define CRASH_ALIGN			SZ_2M
>  #endif
> +#ifndef CRASH_FIXED_BASE_ALIGN
> +#define CRASH_FIXED_BASE_ALIGN		CRASH_ALIGN
> +#endif
>  #ifndef CRASH_ADDR_LOW_MAX
>  #define CRASH_ADDR_LOW_MAX		SZ_4G
>  #endif
> diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
> index eee37a11380c..d3364242e3a9 100644
> --- a/kernel/crash_reserve.c
> +++ b/kernel/crash_reserve.c
> @@ -393,11 +393,13 @@ void __init reserve_crashkernel_generic(unsigned long long crash_size,
>  					bool high)
>  {
>  	unsigned long long search_end = CRASH_ADDR_LOW_MAX, search_base = 0;
> +	unsigned long long align = CRASH_ALIGN;
>  	bool fixed_base = false;
>  
>  	/* User specifies base address explicitly. */
>  	if (crash_base) {
>  		fixed_base = true;
> +		align = CRASH_FIXED_BASE_ALIGN;
>  		search_base = crash_base;
>  		search_end = crash_base + crash_size;
>  	} else if (high) {
> @@ -406,7 +408,7 @@ void __init reserve_crashkernel_generic(unsigned long long crash_size,
>  	}
>  
>  retry:
> -	crash_base = memblock_phys_alloc_range(crash_size, CRASH_ALIGN,
> +	crash_base = memblock_phys_alloc_range(crash_size, align,
>  					       search_base, search_end);
>  	if (!crash_base) {
>  		/*
> -- 
> 2.56.1
> 

