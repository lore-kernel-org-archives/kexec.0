Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63F8606A33A
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 21:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kxZOoxa9;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZDe/GRFq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SJyi9kW5JSmmAcSQ6fbnjP9UUouDRx7dXpCshsBVOj8=; b=kxZOoxa9OyNd6ytZaxvP/JYmXB
	C+Ta+xUCpD00F1KbTuXjO/y/gCjRdXNQMVBX5kiJd+M5fdeCX75RxOt1MUCO1fvRqKrV2zUPcvoQE
	w/qjHrpzxvt89l3cRO9QSdI3FpsYUiJddqche0bfgY3oTlbGSLZtWXTWB3PpF1VfE7anjwv4+Q3yW
	EBoDZaPixagg6XzJvtx9tITkYy9/4Dlm1N1T2lvXvLBX0ZYEtA6srN74IN7wxk0yJMQPr6GmQSqqC
	Y5OKsjlMMTKexNGbH2nH3Km7XbTDIDnWiL0Op+4Ssm2qRI2ppdD43VycZKrsXHdpaUMmFKjpPKTjJ
	wWKT+upw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2tK-0000000ARK0-1p32;
	Tue, 08 Dec 2026 21:38:30 +0000
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2t6-0000000AR4t-08VY
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 21:38:19 +0000
Received: by mail-yx1-xb133.google.com with SMTP id 956f58d0204a3-67921b515a7so65430d50.2
        for <kexec@lists.infradead.org>; Tue, 08 Dec 2026 13:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765894; x=1797370694; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SJyi9kW5JSmmAcSQ6fbnjP9UUouDRx7dXpCshsBVOj8=;
        b=ZDe/GRFqyjv/tKyFYqctLLocJ0aTQgKyGAX2mGwtACBsKx2AaoyqPhDjytq8Wn1euw
         UjcaXPz3jmxf0HLM+vJrTajUKFIIOTEbAAt4pe2FHUVlIhG0gsSdDi+K+ICfZe5xLeHr
         u63Fx3RiFt9cG08bDD/lE/mVPBARfpvCkLiF4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765894; x=1797370694;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SJyi9kW5JSmmAcSQ6fbnjP9UUouDRx7dXpCshsBVOj8=;
        b=crCUlCwcc0JPiVRxCxt3quY62CGpVGgJdV5HKtPiGOpCbUuzj+bDmHXaORxBRLfV33
         c2K6BBa2G9B56WQIe43WL1RI86r2M10TrbjBnpBeB7zIaIcnUe+93Z/1D7iKIVGTLGCD
         XKrS/Y9zKVSv/0JIrXXIJNjlWCCB6CASO9D1FdflElPN1OmK1PCep2caWNi78CXCaKxO
         IZVMbjSIt/vQbEulQ0afSgnOX7ez/v7FqjkDzBlZ1PvmCqmvRmTYNAygPN/Iyr7cNmJv
         hWsGxPvfbLDLtuKDdLSEorFtnLWQ9++osCigUQvjIhnEuKKacYx4T0mrxA8u66l73ZNA
         +ANw==
X-Forwarded-Encrypted: i=1; AL+hErFtCNO+WJNf5fLC7NIZIbVW9FVBo6e0bQxqGciLhbri4tivEYisAvrGcb2xeuy+g1QHAb3taA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFZ47VYYchRejbegmF8Z2AJp/hgkcKph2mqooNkDA4aR2uqGd/c
	z7oQ/sZPOWM3eljq3ZX07zOyjOkdd6uB1yCI5hSGE946ph76z+IorgipducRGkkRfnQ=
X-Gm-Gg: AZFdTZcI/4IIacDd8SbdMdWuSgPEqKBL7jPK1nsQjBp1HFvIENl3VovU0gKeW+77SDF
	cRFji2zCGBpSlDj/nYbAUmIICN9/gdgoYgv/OuPswdh6f3fGo19tICiJxf6w0s22RzkuLhqp1T1
	w5SkV3b/NBcXEwF8eiuIXGR8vRBULXFGSglUllHrKAlC8ELKqqis8m2lL221dmmIaPsKuuyoVcJ
	0I0mh6o0zoekDpejG8h89SRhw4/LcmE/kDGCwQWqHA7HWq8jiUfdsvUbg+WQutVAy3Vh+aML6sh
	fHCCnS3QD9xvLbFL96QxN6GrycO3rapRMlwK25Con/SlEKWdAW+VrOJjiufOBMsw0EXhPpUvRDb
	5GCk9QW4L3Dh/tpZDC/5ue5EUfz8OrG4QuCBLdz6vTIkVicfDnE/9xiVS5SozHhER4wFP+uqDrx
	MLLFECDTDpgwRnelSp/vOL+GSleucdHhACreZDIN/nPfsRA+S7hKUpAgnZnrnyMLdv51WCeRHP/
	AjCu2Agr7DnhagD5MtUzlJueu1++No4IuZvPMew0DumOXMUlRe34Mm+JNuTzr/XkOe6DkwKvixQ
	zoctGzfBWWiHuKIYZh8wkH9f6G7Fn4BZL9raphsKHwKMEHa4sRcvbMFNBtPvnrWWPnCXp3knAMe
	fhwjvhztSPITv1g+3lnLmrBywASPRMGO3FAG7EzfdsFzNgMyIOYoTyEVP8jjJchvji2EbBouJ1Z
	bAHuR5Gt3LkMaoVNvmBIjjsDPI655kq/6EpaZ2tVUNfo0URYCHzsjCVpyizWzh7PgqV0XQCOz3H
	H/RuXGAwCa17hbn3DY=
X-Received: by 2002:a05:690e:13cb:b0:67c:17fb:ec8d with SMTP id 956f58d0204a3-6802daf98c0mr223268d50.27.1796765894028;
        Tue, 08 Dec 2026 13:38:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802c369eb4sm405406d50.1.2026.12.08.13.38.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:13 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:11 -0500
Message-ID: <938034baad21299a511a209feb01dac97e8adb9e.1796764253.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764253.git.chris@chrisdown.name>
References: <cover.1796764253.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/3] x86/crash: Reserve crashkernel=size@offset at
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
X-CRM114-CacheID: sfid-20261208_133817_065838_C1F004C9 
X-CRM114-Status: GOOD (  20.48  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Before the conversion, x86's reserve_crashkernel() only used CRASH_ALIGN
when it searched for a region itself, and asked memblock for 1M
alignment when the user gave an offset. arm64, riscv and loongarch
already used their CRASH_ALIGN for both, so x86 is the only architecture
whose accepted offsets changed.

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


