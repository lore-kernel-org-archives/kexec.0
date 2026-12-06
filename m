Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACFD606A33A
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 04:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xmalHB1P;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oGLcfCkt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iSzoi/8dp/5txZk2YhVZhlHRTXURk6FMkh6ukirRPnA=; b=xmalHB1PjLP2A6nByEykpjoYrm
	T9AfN9jy1LkNPXh4Y4uILWpcg8abtppgycq5ipgwTvAZBwElSQu6/gLp9q0FMT+AO/jzkvx4HUsIV
	teBEPu2gmfFlR5204XB+VMvdr3zO7XKeZ+EFyMGgxU2b39LDjTzfZ8lXpN87j9zvxj120AFVAHsO8
	093+5vOHeqvcXNshvv6k0JsUenosfXt5+XKjOlndyII3wvK9qadX+oTDRwroY/6W0ymw0AKB3jysN
	acJ98kERQc8rZivkkZFLRLeykJ3umRMJy1j7u0JF3mTZsYQIUZ91VPzF9BgYaDqd73NFUZSKuaa/F
	ocL83QHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3eg-00000003DBf-1jhW;
	Sun, 06 Dec 2026 04:15:18 +0000
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3ed-00000003D9e-3FHB
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 04:15:17 +0000
Received: by mail-yw1-x112c.google.com with SMTP id 00721157ae682-8b4d26094beso17774397b3.1
        for <kexec@lists.infradead.org>; Sat, 05 Dec 2026 20:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796530514; x=1797135314; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iSzoi/8dp/5txZk2YhVZhlHRTXURk6FMkh6ukirRPnA=;
        b=oGLcfCkts09MIdPWC24KrlkgjbY2382l1Li9agnB+8gmLbGs6ANHvgfylmdjYe7YZQ
         gLZ3IxYMeJUS3dhbmxBU2PwBAAshFOpw4inB6qAntjC5qL8XhDlGTPlrUEOqzqaD9gRV
         zCuNNCfH814SoCIsfVQLWIybf7JR6bvonP+eU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530514; x=1797135314;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iSzoi/8dp/5txZk2YhVZhlHRTXURk6FMkh6ukirRPnA=;
        b=jgG3DQAxVEFKw+XfxzcdXrnpD8Jo80I9MelkJSMKjGys7SewJBf+BUYEr4EI/iPd1L
         UN9qxWCLH8IMvMUQk9rXxQSyQ2B19rRim0vdqQ12gdIOmInKZotemIQCI+vKn5sL4TLN
         IMhvgcEMY3nU3Oa6pglCEtweV7BkNoZFzGLHLZrnJYWPTysBEzq0kpKdYdlxFY5FdOci
         lezCLx48gCkv7gh6z9/Zx6Pc0ABYhhFEJJlQ1X2ZeuM3GyE1nTWFHu7pet3TtIRdpNvz
         aDzT04Vmokm8CJs6WMXZJz167Ikmd1y7gPolc43MJ1M6wI5/ih98AdXJK1NAEsIB3tL1
         Qyig==
X-Forwarded-Encrypted: i=1; AL+hErFAlrPdcFaSCgl5YWK2xGiEAbYf8cWl+x2YOCOfaBTDvdAqVSY+FScshyj1tfhhibua4SWwng==@lists.infradead.org
X-Gm-Message-State: AB4q+uHEF2jdnKSFvh22qYneJacbdtQDDH4V5EmbNq96Wk8RqO+6/buZ
	b6trcvhyLNg+Jsq7Tg5dgaVnePKTgwPYgkvz31lcnwYjdEAoSvWu3cMPvRPCMf6+poPh4KS+K1T
	ADUc7fqM47V/euQdMIA==
X-Gm-Gg: AZFdTZfh7JUPH6fbvadWSUrzDHBUQsXlGiEzGFHfIoG4ztwBfKIWlqTOjcPHTigsyCs
	y52AEWeoNj/Y9CPbfPZPchGZI5H3J9C1EGn4cA2uKuwzpk2VhZA3mzLoJRXEwRxRVfn5EYzGmrb
	4l/xAa0pTSF+IORrPbecmrYPNEYVrhm/Q85PmMnPBIx/puAj8EPm6Kx5d1xRVwgRp+q7dzybAUJ
	bGkvF9jPinNwFp6PtPITGDo2TucixxjZN5gyNyw2SFkDuzMSy3mKZZ5KtmdcB6cxjr6W6p4FRhr
	GZHxQ9WTlvYNJEl/yITt8Zf4eGoxjQg49idpe3Ptk+jTdDD0GPRnYHNyDI/PeX2b5xLlAiwqM0L
	WegC2rr82q3Ee+yIRpFXnElSlnqnOjX8kDkByyInukxs0WQjUWbaq4839wp+B9nH00YIOcC2Zqx
	0CVnlBxartfFNSX2Fh5M7x2w3/KvOiuSo+Q6hFLGNEEnUhzB8iUEzA4/rMXM8G3CYnaH0O0X4Yz
	7EhtDK1G6lEao2+TZoO+c9oTSsnE4kBAUk657UwP3tM4BEhzCbkyaZq+QAMBA5FjaHSNAWs3uNo
	4cvXBUTnYCbuoAHRwNWD+mBQ/v9U7PzmEtd0DsWjf64mocmRRHg87l6KpZwFDjEj7NJus7ZsPj3
	kuXPkOPL9mva0snL+Wfuz6gAoYhmmvGt93qFYkCWFDvtIEbY2ImNVTgQXWcL9rGGuueWEYAhbh0
	W5TpCjiAxABa0+qVCU2eL/HcOMD5O/H443QVsxE1qyZTAAzICM9+UI75mX5m3U9lEgtT1O81Gkx
	twPSnTXFbMLfJjwRgG9Rg0=
X-Received: by 2002:a05:690e:43d4:b0:67c:1d73:fd3d with SMTP id 956f58d0204a3-67f72473ec2mr2140638d50.108.1796530514443;
        Sat, 05 Dec 2026 20:15:14 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1e19asm2855553d50.18.2026.12.05.20.15.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:15:13 -0800 (PST)
Date: Sat, 05 Dec 2026 20:15:11 -0800
Message-ID: <3984142382337d767194263a4e23ad15c8814a81.1796530230.git.chris@chrisdown.name>
In-Reply-To: <cover.1796530230.git.chris@chrisdown.name>
References: <cover.1796530230.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/3] kho: leave inherited bootmem alone if the handover
 fails
To: rppt@kernel.org,
    tatashin@kernel.org,
    pratyush@kernel.org
Cc: pasha.tatashin@soleen.com,
    graf@amazon.com,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_201515_829247_F7E50EAD 
X-CRM114-Status: GOOD (  22.68  )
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a cold boot, kho_reserve_bootmem() reserves the bootmem areas in
memblock, and kho_init() later releases them to the page allocator as
CMA. A kernel that was handed its bootmem areas by the previous kernel
boots out of them instead. kho_init() must leave them alone.

kho_init() tells the two cases apart by whether there is a handover
FDT. That doesn't work if kho_mem_retrieve() fails. It clears
kho_in.fdt_phys so that KHO users don't treat the boot as a KHO boot,
but the bootmem areas are still the inherited ones. kho_init() would
then run init_cma_reserved_pageblock() over memory that is in use.

Nothing makes kho_mem_retrieve() fail at the moment, but the next
patch does. Test kho_in.bootmem_phys instead, which is only set if the
bootmem areas were inherited.

It doesn't always stay set, though. kho_memory_init_early() has an
error path that drops the handover as well, and it clears
kho_in.bootmem_phys too, since kho_memory_init() uses that to choose
between retrieving the handover and reserving new bootmem areas.
Nothing should reach that path either, but let's leave
kho_in.bootmem_phys set there, and set kho_bootmem before anything in
kho_memory_init_early() can fail, as kho_bootmem_overlap() still reads
it afterwards. kho_memory_init() now retrieves the handover if
is_kho_boot() says there is one, and otherwise only reserves new
bootmem areas if none were inherited, as the kernel is still
allocating out of the inherited ones.

The next patch is only safe with this one applied, so this has the
same Fixes: tag to make sure that a backport doesn't go out without it.

Fixes: fc33e4b44b27 ("kexec: enable KHO support for memory preservation")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 39 +++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 342099d4dea2..959413599073 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1928,10 +1928,15 @@ static __init int kho_init(void)
 	if (err)
 		goto err_free_fdt;
 
-	if (fdt) {
+	if (fdt)
 		kho_in_debugfs_init(&kho_in.dbg, fdt);
+
+	/*
+	 * If we booted from the inherited bootmem, this kernel is already
+	 * using it, so leave it alone even if the handover failed.
+	 */
+	if (kho_in.bootmem_phys)
 		return 0;
-	}
 
 	for (int i = 0; i < kho_bootmem_cnt; i++) {
 		unsigned long base_pfn = PHYS_PFN(kho_bootmem[i].addr);
@@ -1986,21 +1991,12 @@ void __init kho_memory_init_early(void)
 	if (!is_kho_boot())
 		return;
 
-	/*
-	 * kho_get_mem_map() should always succeed. If it fails, kho_populate()
-	 * catches that and never sets kho_in.bootmem_phys, which stops memory
-	 * retrieval.
-	 */
+	kho_bootmem = phys_to_virt(kho_in.bootmem_phys);
+
 	mem_map = kho_get_mem_map(fdt);
 	if (WARN_ON(!mem_map))
 		goto err;
 
-	/*
-	 * kho_bootmem_overlap() needs kho_bootmem to be initialized. It is used
-	 * by free_area_init() on KHO boots, so initialize it early.
-	 */
-	kho_bootmem = phys_to_virt(kho_in.bootmem_phys);
-
 	if (kho_radix_init_tree(&kho_in.radix_tree, mem_map))
 		goto err;
 
@@ -2010,11 +2006,11 @@ void __init kho_memory_init_early(void)
 
 err:
 	/*
-	 * Failed to initialize preserved memory radix tree. Clear FDT
-	 * and bootmem so KHO users don't treat it as a KHO boot.
+	 * Failed to set up preserved memory. Clear FDT so KHO users don't treat
+	 * it as a KHO boot. kho_in.bootmem_phys stays set, as this kernel is
+	 * still running out of the inherited bootmem.
 	 */
 	kho_in.fdt_phys = 0;
-	kho_in.bootmem_phys = 0;
 }
 
 void __init kho_memory_init(void)
@@ -2025,9 +2021,16 @@ void __init kho_memory_init(void)
 		return;
 	}
 
-	if (kho_in.bootmem_phys)
+	if (is_kho_boot()) {
 		kho_mem_retrieve();
-	else
+		return;
+	}
+
+	/*
+	 * If the handover failed, this kernel is still running out of the
+	 * inherited bootmem. Only reserve new areas if there is none.
+	 */
+	if (!kho_in.bootmem_phys)
 		kho_reserve_bootmem();
 }
 
-- 
2.56.1


