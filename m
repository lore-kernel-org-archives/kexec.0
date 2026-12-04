Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42426606A322
	for <kexec@archiver.kernel.org>; Fri,  4 Dec 2026 20:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yUnZorZu;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=DtIPYChy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6CV2wtDkFl+1pJZPW0awgPER/A2d8IQBNVGoWjb5ryo=; b=yUnZorZuNlVwDcNa4+PxL4ailR
	GDq1ugYiwLwUnFqo9WLcPcANxIFCTiMz98QtY6PF6saZ146Wj6NQiUf3VyFOwv3nQuA/hdZIshtJE
	DM1ecaFHbUMZbBlH/0COgLNGJ2ws9iZQyjg5gXKuInrddf2DK0P5QHdSeAY1aUFPX3eAQ73f55oII
	ilZlYADTIcSXNqfkInXoq5n4MgrckPZCPL7OltNJBLp5QY7nLEaS2e70tjeL3d9kn5dZPsmGw+uBw
	WLoU7GBWh+H1mWeEHlyoEuyq36E5gnHpNHhncHVuVQpjDRxhoUc7UFqKicDuIONnIVxNRNsj+9A22
	Yt6S/ACg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaNH-00000001UjG-43Y0;
	Fri, 04 Dec 2026 20:59:23 +0000
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaN2-00000001UhQ-1txJ
	for kexec@lists.infradead.org;
	Fri, 04 Dec 2026 20:59:10 +0000
Received: by mail-yw1-x1131.google.com with SMTP id 00721157ae682-8b4efdc8c20so9423767b3.1
        for <kexec@lists.infradead.org>; Fri, 04 Dec 2026 12:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796417947; x=1797022747; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6CV2wtDkFl+1pJZPW0awgPER/A2d8IQBNVGoWjb5ryo=;
        b=DtIPYChypbr/LrZTyQkvFAR1RS+/m7Z2XGDq5wqF+yN3LcMT0oGln0eSh7oXV3Lx1i
         3J7myNqBpdM8qWlnrYeHzvmxgZxgIcXocXP8HSxx8OWkgyRwKdaRYUbiXKan87FzYBvq
         ovTDZOS88jkoZyL9tDRhVeRlrYsIEefq1LPTk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417947; x=1797022747;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6CV2wtDkFl+1pJZPW0awgPER/A2d8IQBNVGoWjb5ryo=;
        b=WCVEU5kIQou+rJAlYmOrKZxSNEI+e4crE+dgSep5fdDJD38GmQY8nTr4muh+N4fKib
         7LEB/Rz8DGpevJaHJXfKiq7eli5fhzBU6xiLZCuM8rt8iRy7Ukl8B4OUJZFDuREqiQ9k
         W5FIhI40g0ov/IFZ8K9vjATA3pCG0I3o3i2sLoX6NJ8QSJSyljrsxN6DDE8q7L4vYQRK
         HRGBLNw1WS5lMRI5lUGJjqEX4DC+OgHL4IcrlLY1Vug2mNcQH4wQWyass4o6Sb/OkgfM
         ovtI+w6hqvicJaEsEo4nfaw2gaVeUz/CJ/4LsnugXzbiijtd92WX2+Q0sI4jtS78sUoo
         u3fQ==
X-Forwarded-Encrypted: i=1; AL+hErFBG4XH7VW1cej5qeH+hO45WNoiezXHp7PRDy+2xoY+krNqtJmmBf4LHIAjzVyDLPLay6v/gg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGjNifL8wWu3Jc4tyOCf1grN57qsVZwYKz9HTFXky0Eqsv9kEhR
	jBkViAJg/XCgjlU31ZFeK0jaEd8xmToVpfxKoudHOx/V5ksh/hT32mp1EP77ogveAOU=
X-Gm-Gg: AZFdTZeXgL0Ri4ZHdc+OA7aX7OWuABGksH3IGOZoiSkP9lq1O1pQz6B191qKnWWAtoJ
	oUVt6lWUCpVM/da89veCYpTMQ1poSizwQi9ZBWhiKg37f2wkcsIefQp3ul/XD3XKzBL8rFrtWeL
	Gpt3TlHdL4mBDAu8PWBNzSwUPontla5tshVXivcpxq0ZxaFRu6VhpLtT1ZKSlcUIUV+rvslICgo
	C7VJmkQtUvnz1W/MMUY83mGQjL4IvqcUxKqM5i5CAoui16zvFUplvtTjNX4M7rUDJxirKrSb2JQ
	6u5uLyjuOjd9QUegbvP+Awj8CRyQMvPTrQ3UQHYL6AbTTXZ/6hycGDiTGZr8u4COG2IDbB4Y1GB
	gaaLajXC+AJmywq8mqwkm1HwIR2VsJY9a+f1fFOy+T1vFb7jkLiWJzSNnz3CGyj92BMyxXi+U3R
	oAzl2/9yxsKxEGbYdMiogNDVZhrvopn803425uNjXefC9LGmOVGs1+IptmrM80mnsfaKCTx4MsD
	kfIcw59DdftCaXfHXQEP98jVtkE+4Cbd8lKSoAnOrxTCCJ90gTaCc4iuDE/5Qxi6JzM/ZF5nOMG
	ZHtIQ15ldzntJs0NfNB6RFdZ/Pfia0BQbDKg1A2VBtff3N5TfJZ9d6l1pMJCfgUbKqMC4UKoxLh
	i2IyNyDp/AGzIMEVccjDAS6qEFoj/12hYwPGPHjYGxOvPdeL9BnJsCqBWMvkQtGW+66e0yUjYNl
	/Ow/EccI85oSIsnLPQweCJvpVDKrUqF2fRy0CFSPD4iCa1TTaA55g/2SvYBGwqiivHMO16fA0QF
	PiML3u7IdYRbNBU+DAouqItoQvKT7jh3q6HF3du7aZp
X-Received: by 2002:a05:690c:4cb5:b0:8b4:ca74:6f6b with SMTP id 00721157ae682-8b660d4ecfamr17849847b3.36.1796417947049;
        Fri, 04 Dec 2026 12:59:07 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b658c45ff8sm14690057b3.0.2026.12.04.12.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:59:05 -0800 (PST)
Date: Fri, 04 Dec 2026 12:59:03 -0800
Message-ID: <02d1d407213475eee84315642dd1327d94413f28.1796416344.git.chris@chrisdown.name>
In-Reply-To: <cover.1796416344.git.chris@chrisdown.name>
References: <cover.1796416344.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/3] x86/crash: Reserve crashkernel=size@offset at 1M-aligned
 offsets again
To: Andrew Morton <akpm@linux-foundation.org>,
    Baoquan He <baoquan.he@linux.dev>,
    Mike Rapoport <rppt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    x86@kernel.org,
    "H. Peter Anvin" <hpa@zytor.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_125909_511604_D3B77AE4 
X-CRM114-Status: GOOD (  19.19  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since x86 moved to the generic crashkernel reservation code in v6.7,
crashkernel=size@offset fails for any offset that isn't a multiple of
16M. For example, on a 4G x86-64 guest booted with nokaslr, where we
easily have over 1G of free memory:

    crashkernel=256M@1000M
    crashkernel reservation failed - memory is in use.

    crashkernel=256M@1024M
    crashkernel reserved: 0x0000000040000000 - 0x0000000050000000 (256 MB)

As you can see, the messaging we give to users here is a bit janky too,
that's fixed in the next patch.

The bug likely went unnoticed since the usual offsets are multiples of
16M, but nevertheless this means that a command line that worked up to
v6.6 may have silently stopped working.

For context, I ran into this in practice when testing kexec/KHO code,
and was rather bemused by the error given (which is also improved in the
following two patches).

To fix this, let's add CRASH_FIXED_BASE_ALIGN. This is the alignment
reserve_crashkernel_generic() asks for when the user gives an offset,
and it defaults to CRASH_ALIGN, so other architectures are unaffected.
x86 sets it to 1M, which restores the pre-v6.7 behaviour.

Fixes: 9c08a2a139fe ("x86: kdump: use generic interface to simplify crashkernel reservation code")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/include/asm/crash_reserve.h | 2 ++
 include/linux/crash_reserve.h        | 3 +++
 kernel/crash_reserve.c               | 4 +++-
 3 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/crash_reserve.h b/arch/x86/include/asm/crash_reserve.h
index 047f638a766d..b5dafc771325 100644
--- a/arch/x86/include/asm/crash_reserve.h
+++ b/arch/x86/include/asm/crash_reserve.h
@@ -5,6 +5,8 @@
 /* 16M alignment for crash kernel regions */
 #define CRASH_ALIGN             SZ_16M
 
+#define CRASH_FIXED_BASE_ALIGN  SZ_1M
+
 /*
  * Keep the crash kernel below this limit.
  *
diff --git a/include/linux/crash_reserve.h b/include/linux/crash_reserve.h
index 30864d90d7f5..5c8cce363147 100644
--- a/include/linux/crash_reserve.h
+++ b/include/linux/crash_reserve.h
@@ -46,6 +46,9 @@ static inline bool arch_add_crash_res_to_iomem(void)
 #ifndef CRASH_ALIGN
 #define CRASH_ALIGN			SZ_2M
 #endif
+#ifndef CRASH_FIXED_BASE_ALIGN
+#define CRASH_FIXED_BASE_ALIGN		CRASH_ALIGN
+#endif
 #ifndef CRASH_ADDR_LOW_MAX
 #define CRASH_ADDR_LOW_MAX		SZ_4G
 #endif
diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
index eee37a11380c..d3364242e3a9 100644
--- a/kernel/crash_reserve.c
+++ b/kernel/crash_reserve.c
@@ -393,11 +393,13 @@ void __init reserve_crashkernel_generic(unsigned long long crash_size,
 					bool high)
 {
 	unsigned long long search_end = CRASH_ADDR_LOW_MAX, search_base = 0;
+	unsigned long long align = CRASH_ALIGN;
 	bool fixed_base = false;
 
 	/* User specifies base address explicitly. */
 	if (crash_base) {
 		fixed_base = true;
+		align = CRASH_FIXED_BASE_ALIGN;
 		search_base = crash_base;
 		search_end = crash_base + crash_size;
 	} else if (high) {
@@ -406,7 +408,7 @@ void __init reserve_crashkernel_generic(unsigned long long crash_size,
 	}
 
 retry:
-	crash_base = memblock_phys_alloc_range(crash_size, CRASH_ALIGN,
+	crash_base = memblock_phys_alloc_range(crash_size, align,
 					       search_base, search_end);
 	if (!crash_base) {
 		/*
-- 
2.56.1


