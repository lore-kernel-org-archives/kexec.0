Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EC5606A69A
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 20:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kTbO4Mlu;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=U1O8muAf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6CV2wtDkFl+1pJZPW0awgPER/A2d8IQBNVGoWjb5ryo=; b=kTbO4MlumFYxJYySDYOqgSW81N
	mwN5gRpBcnudQVgdhRhQKqhpqlOhM2OdgSNdXMwutoLAnAB9/SxN4VsY9Jz/iJCuLclfRHIf0h0uw
	YRPVxDHwJVFyvBLQYkTZp8h6/ef+zhV1ED+mqf9hoIZ1IwcSTblzgYwob4TqAuA9Cu1nfj7UOVKYT
	yBfdQKBnsN0T3UppAqfmaZxAHCCYu7KAsMVr2SK04xWkCgvfYeT4Aem6A9VZhEF0YjQ3V1O9glwxl
	hS7knD0umVUxmohzRvdnWuka5C0creXBM45RrFU8D+Yf2dWBouc8LuWwJ9NW7D/eyMzh/oh++8Ujt
	H5Bo9s5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafQe-00000007F95-1Wsg;
	Mon, 07 Dec 2026 20:35:20 +0000
Received: from mail-yx1-xb12a.google.com ([2607:f8b0:4864:20::b12a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafQb-00000007F7R-3gV7
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 20:35:19 +0000
Received: by mail-yx1-xb12a.google.com with SMTP id 956f58d0204a3-67da62357acso82929d50.0
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 12:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796675715; x=1797280515; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6CV2wtDkFl+1pJZPW0awgPER/A2d8IQBNVGoWjb5ryo=;
        b=U1O8muAfMv8ifovS9xGPgjpRJQozlDsIvyK6xHrrlXcBVFY9t6uFA4Z+muaE9EITaP
         ztA5AytJMNebESsYBAgNjIURVzZ2Y7MyiEiDdH/FZdffGwXlrjQXoLb20h9t7JJv+1WK
         MADdCd0gYb4ePnOHKsbr/vZZc1sMBO0o+MRjA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675715; x=1797280515;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6CV2wtDkFl+1pJZPW0awgPER/A2d8IQBNVGoWjb5ryo=;
        b=V6k2x4p4AxOqOFB/3W9wdZquU4ZoVugcfqBXZ8Lxzl2A9c3bOhjby6axn5GTojsPBM
         ztiF6vnyD419sipqZligyCR9MRGrMd7SltBePBdYso+0i3UvIVyyHK7HjQ11LvLL1Asb
         RjnTQBNdaMvtQ7jQLswWDeUsfIdhiuZxFww/5+BfBqwKVmZ8+pIAX5vaM528BIvCI0xW
         kAMsLe5tYwLAuZPyRgRYv+kb85L9LqOUMQsjJIuL7FbNkz62ZHnLp3r6sY4mqCP08znA
         N5NUFj4evTeWgxYSnPUCrIvYZAz9goM1SwIpCFAumNxOQJ2tCaIpgACaFBC36dyyU9Sg
         PBAQ==
X-Forwarded-Encrypted: i=1; AL+hErGNh5hRvXPhcBHG+RSPWXddyiY454UCdNZHHDuWLBTii03XrwDDnHJ7BtVK+5cm+gOH9Vbrag==@lists.infradead.org
X-Gm-Message-State: AB4q+uEe5R1Lf5oi4DjjIILhk0IIPFQJtRBe3FXvMlFzxo8r23sU2nEs
	8ClrE2I64AzuRkWqVdCX+5fwNV0RHWiTcajIWXPXuRDjX1vcBGsBIFBZGVzBgG740m4=
X-Gm-Gg: AZFdTZdJu1b+sDhCGiAwo4kHMi769ok8DKzEVFnR5Zk5N7sbPzPE8wfN4xODYkgs4Jv
	ELfZLo2zl+2XRFYiMUJNlhVa0xClOzlCrBtMv6zRPW+M72oGbpJKTFZ9grOazt4SkUAW6D7MM7j
	dVcCf8gkxm794tPUhwaobciLZwIkUmNJxEQmshszEsBCFI8DwlAkp9jsP5plYR3gusx1qdHHdEg
	IIFHRzNhy5yFAnNMg2sidDYrjTFOMZV0whLedVh3HVVp+RaSw11MUvHCpsN85Bi9UOpNYbNHY4E
	W2iPvNzJPKhQcash+EotWgKi5ZAZkv45VZO+WVBIwstAPCEhC1OSjHELOmT12U3v/tcaVmGdrOc
	nlL2sBtrmQMBBR+7mfn8Rujtl+UWEHzlxoYyrNLX6QqR/FQ3BkOvjkpiosTylxa+VBOLVIaQoMt
	PE6dyID5irsrbDVbuiNY2UU5+fFf3bLxYZjOuBNnUHKJkckoFwucPBJP96nK9Y107ExFpWLkD93
	qQVJfe2HKrARpme9PbtQlnruv44IBxxOoCyPhHMnG9pMYtRQBp0COEwGlPTvw21hNcDge3Crc9T
	+WtbgrxkThXPda1ipSV92+rj68b3McARuGN7NmtSOOJgDX4Z2kYZ3QfrBtYRLiI79SZCDcDqsTe
	bw9DCUFRRY2hR0eAgiYB3MWMTlJS8qXCdRITJZfajV8tjRb+J6zpS7cy+pJgrC57tF6LajaWGNc
	21DrlRDBjXVOvnFzSmIVwg+h3i1mreMywyus4HuFrWuTJSxB2sjKpa+PjaWfHOuY09NLjtF5HQe
	kxcNso3/VWLFzhSsbnDWBDYs8k5jXeomBgt2EVgDLoV
X-Received: by 2002:a05:690e:a48:b0:67e:bb56:2523 with SMTP id 956f58d0204a3-67f7242aad7mr5102082d50.31.1796675715278;
        Mon, 07 Dec 2026 12:35:15 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd0378dsm5273860d50.9.2026.12.07.12.35.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:14 -0800 (PST)
Date: Mon, 07 Dec 2026 12:35:13 -0800
Message-ID: <6bb98c3aebf7c7fe676f688283f05a595ee3ebea.1796675686.git.chris@chrisdown.name>
In-Reply-To: <cover.1796675686.git.chris@chrisdown.name>
References: <cover.1796675686.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/3] x86/crash: Reserve crashkernel=size@offset at
 1M-aligned offsets again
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_123518_120241_A96C9FAC 
X-CRM114-Status: GOOD (  19.74  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


