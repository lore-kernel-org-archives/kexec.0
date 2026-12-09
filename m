Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A81606A32D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 02:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nIuiZI7+;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ov5tAz4B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pq+dJ3dFm8KrhFVAwDzaxsTaeyA8ja/l1OTYKZNRC0s=; b=nIuiZI7+0bcDGQ5hNLQowmVtCk
	EN3zaGq962rFc0XAFafq/EiuCUM6cPF8oCvsnCgdsr2MudbJ++nc04SAQPJ4JEDAORELnwQ9asrRE
	veITR5uB4o3vYPv4wQ/LJjURvWAoMsVWZWcTn3tlWYJNx/gQibQVs5IQM6JghLaiz1lxhei+T1mti
	0zqKe09pc8y/Q75yzK8E+LALx6AQvf786DPIlh67z37znw5wvu761tYfqi+ZP0MbMmygAfC8b5spA
	2gT305a+YH+FhP5lLUL0VL+bnTaEHaaUamOKyguhZQDlaDnu+e6bFbKrdRLTK6HscSIVotvvtKHhZ
	y7492JRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb73V-0000000AiEo-0gd8;
	Wed, 09 Dec 2026 02:05:17 +0000
Received: from out-33.mta0.migadu.com ([2001:41d0:1004:224b::21] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb73N-0000000AiE7-10lq
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 02:05:11 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=583jNNzPWxrbNoEW29OYPwxvhHxtPFX1FHJ6E0K2Fcg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796781907; v=1; x=1797386707;
 b=ov5tAz4B0wgt7zgszPA2bmZLxmd45didwejD5A6bqMVY5HCDlSn0nxLs4UBlG7iBTYzgnRC9
 NNxbUudYBqkv2T/n0I8WuKrBui2j4BH1X4x2bHQm3wBp7rnusBfLU9HQtA4b5FB92wIS7NX7Z5f
 8p0on57lw6R67DmsncY0IiWc=
X-Envelope-To: kexec@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id 5db3bee392f70d7c;
	Wed, 09 Dec 2026 02:05:04 +0000
X-Mizu-Trace-ID: 5db3bee392f70d7c
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 10:04:59 +0800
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
Subject: Re: [PATCH v3 1/3] x86/crash: Reserve crashkernel=size@offset at
 1M-aligned offsets again
Message-ID: <axi3S2eSPGRh5D4J@fedora>
References: <cover.1796764253.git.chris@chrisdown.name>
 <938034baad21299a511a209feb01dac97e8adb9e.1796764253.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <938034baad21299a511a209feb01dac97e8adb9e.1796764253.git.chris@chrisdown.name>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_180510_324042_404C20B5 
X-CRM114-Status: GOOD (  27.47  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/08/26 at 04:38pm, Chris Down wrote:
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
> Before the conversion, x86's reserve_crashkernel() only used CRASH_ALIGN
> when it searched for a region itself, and asked memblock for 1M
> alignment when the user gave an offset. arm64, riscv and loongarch
> already used their CRASH_ALIGN for both, so x86 is the only architecture
> whose accepted offsets changed.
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

Acked-by: Baoquan He <baoquan.he@linux.dev>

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

