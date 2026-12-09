Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006E4606A31D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 02:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4zNZS0FR;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MYLIFNny
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:Message-ID:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SQYyGFXzCm7IwypWmUWoElA3I6944ee/CVOl38/qyDQ=; b=4zNZS0FR2Cjm9xL6feowdQtz59
	32rPLAj/f+4BMlyiaH6SvPcYQxxQTHdbXhHvEOtVggPhvEniVZxMDJ8Y0k+dIOlDlTfJ7ofvVCF2T
	hBSZb6BGQPb7Y/lVSliOEdbNJYlzUicVkt93Clyq53RGq1t1/3oGt1nB/gFjA0lojGb/KnB0PRnBH
	xme+fyw8zBV5cjwNZAP2glBrWekii3gjCHTIYW6U0ML30JUej3exz4rwO7/rgxJhFoT+r49VRuMzC
	2Co59OS8dba99hpNmjozkP8ytMYwrISHYlXVH9r7lMmM4xKd8fu14RSe6HBQjZPIzqgshbByUfF6Y
	LvCurFcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7uK-0000000All9-1PFb;
	Wed, 09 Dec 2026 02:59:52 +0000
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7uH-0000000Alkl-2CCx
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 02:59:50 +0000
Received: by mail-yx1-xb130.google.com with SMTP id 956f58d0204a3-67c24619b19so417400d50.2
        for <kexec@lists.infradead.org>; Tue, 08 Dec 2026 18:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796785188; x=1797389988; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SQYyGFXzCm7IwypWmUWoElA3I6944ee/CVOl38/qyDQ=;
        b=MYLIFNnyWy0MVwTya3Kz51DCPwk94CaGpUW/IMx5jkR2j42ZVoaniGrfCwc/ViINpe
         UHemhKriiccv9FxpfJnGDSaj8qSuYfUm2Efa1e2QZv2va/hnmyR7q2dsdCgL95OKIi64
         bnyc1EncPENtBPqHOXbF/I4jt2dO8qhJkSFKw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785188; x=1797389988;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SQYyGFXzCm7IwypWmUWoElA3I6944ee/CVOl38/qyDQ=;
        b=dgHP8EQy2B+rXzm25v5MKmbTde546DwKEtadgmgoX9qB/qRkdAd+U9yo8omBTQ8gae
         Yz8mQ0TlecFvfYrXXZSZKeDnUJB8EHJXuVpc040ysEuptLWu2jm38j0M7PsdAc+9cs5D
         N8ZeGmvYzuGi7m3JcS4KizBOjZBKa9XlT2U3/5uCK1j7kiuq/J9haq4l3PoVVZ0YPS++
         QU/P0RHNTLQscxOYJ4iYU+b5mstr8OmULO4xXH6Y/09/KjLOcb5R6z0RW2hfgxrPnMWl
         Sq9WS6jSeEQcrKHxy2KREhPz5tc+z0pTB+91iWH7UC4edkEuSWuwX5EBKfxNejqesgZz
         IHXw==
X-Forwarded-Encrypted: i=1; AL+hErGmLR0sARp2KpPU62dE7qtceyo/6ZHeyFzPn85XhD5TaiMppI2ybYTIMUIHEudG9M9jO4I04g==@lists.infradead.org
X-Gm-Message-State: AB4q+uEvVhhWJZvLnkSL3QGevRc0W8iTd4j5dKJ4XpfY4OQzXsntt1h1
	MSaI6nonl+cho9cGhvZ8ZG6Ortn1metqe0Bb7K9UxK3awXqeGu5vnrGI/07CSvLOuRo=
X-Gm-Gg: AZFdTZePDT69ILATjuMtJcwIuHOVP3o1p2Gg2py1n6oI4WdXtSRExTV+04gjv0AtQ+Y
	L342SayxgOUu5d6WF7WqO1EYeE2HLyYhEzyH6BGRx+5EEZp+9nEz7aQfMJ6OMoJc+ozZjqPvKw1
	Qx9ZWnHDy3JX7ACGnYCEfUIOKyIBsDWsGMOpVGYPf4cj3KrUEmF1Bi5WHgP8xsYJqO8p3Fm7KwM
	Rylw7ejtTQYbNzjcQlX9ajRMV3XMGBqb38K+0uIdpJxzYoxM/cIPhnys0uVxSKcH9FkmUU6pHWG
	8FvIhNSz89Pzvl2O1s69oQcyIIz3Flz2VuojIqyDZW3AL9jcuVORfsFDBy8FM4OFIp5dCC966l4
	8AuQshjTIYzb8ZMO4pI0cGRKe1Phk0HHH7iFog2q9/4aDr0+Y5rG+4xSHZ1FkOE/lw/ZzBDXME1
	nLa5aswpRoTMT6O4JFPhyl0DNAlxIdoh9vdxlCN+XCeJjca+GWVIWtmxhsFoatWpNZ5V6Q4L3HD
	I3xO2batnLCrl8gdBInAqbKbKLqnquJAKHCmbut6QoRoHIeub0wwrZm5LO1yEqGiWVmkR4OfgeN
	1BXLxzpffKLBp9IW88sA22K2D0aTPjHXHN0XLiTxZcpIvH1nrfDIGm8U4uW2YYTx+15V7VOsJa5
	AhE/5S9elytAz4nQzf0Q8MhmnG0d7muU5WGsfPsHrnRV5O9QfhtFgu2ThDMOYS5wi9v6zztcKod
	MijhkRTY/geywKpzRRvWVxEfjQhk0ecE8L0I/MQVwkzlzyIQRjycivGpp4OtOrRcfkctEQuDOAM
	Zf02+Zq8V4u29/Alpk=
X-Received: by 2002:a05:690e:1389:b0:67d:ae4c:1124 with SMTP id 956f58d0204a3-6802d929a2amr617983d50.7.1796785187665;
        Tue, 08 Dec 2026 18:59:47 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802c369eb4sm745046d50.1.2026.12.08.18.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:59:46 -0800 (PST)
Date: Tue, 08 Dec 2026 21:59:44 -0500
Message-ID: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] mm/memtest: don't overwrite KHO preserved memory
To: Jonathan Corbet <corbet@lwn.net>,
    Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pratyush Yadav <pratyush@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    kexec@lists.infradead.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_185949_582866_4E2C355D 
X-CRM114-Status: GOOD (  18.05  )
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

early_memtest() writes its patterns over the free ranges in memblock.
After a KHO kexec that isn't safe, because the memory that the previous
kernel preserved is not reserved in memblock until kho_memory_init(),
and the architectures that support KHO call early_memtest() from
setup_arch(), long before that. So with memtest= on the command line,
the preserved memory is overwritten before KHO has read any of it.

For example, on a 4G x86-64 guest, preserving a memfd through LUO and
then kexecing with memtest=1 gives:

    KHO: found kexec handover data.
    early_memtest: # of tests: 1
      0x0000000000100000 - 0x00000000ad800000 pattern 0000000000000000
      [...]
      0x000000013b400000 - 0x0000000140000000 pattern 0000000000000000
    KHO: failed to get preserved memory map
    WARNING: kernel/liveupdate/kexec_handover.c:1927 at kho_memory_init_early+0x53/0x170, CPU#0: swapper/0
    BUG: kernel NULL pointer dereference, address: 0000000000000000
    RIP: 0010:kho_bootmem_overlap+0x27/0x60
    Kernel panic - not syncing: Attempted to kill the idle task!

One doesn't have to ask for a memory test across a live update to get
here, since kexec --reuse-cmdline carries memtest= over from the running
kernel.

To fix this, let's skip the test on a KHO boot.

Fixes: d59f43b57480 ("memblock: add support for scratch memory")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kernel-parameters.txt |  3 +++
 mm/memtest.c                                    | 10 ++++++++++
 2 files changed, 13 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 0b3c140babd9..7159a96b81ed 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4054,6 +4054,9 @@ Kernel parameters
 			fills the memory with this pattern, validates
 			memory contents and reserves bad memory
 			regions that are detected.
+			Memtest is skipped after a KHO kexec, because
+			it would overwrite the memory that the previous
+			kernel preserved.
 
 	mem_encrypt=	[X86-64] AMD Secure Memory Encryption (SME) control
 			Valid arguments: on, off
diff --git a/mm/memtest.c b/mm/memtest.c
index 520d41534cfa..1bdee49451bb 100644
--- a/mm/memtest.c
+++ b/mm/memtest.c
@@ -2,6 +2,7 @@
 #include <linux/kernel.h>
 #include <linux/types.h>
 #include <linux/init.h>
+#include <linux/kexec_handover.h>
 #include <linux/memblock.h>
 #include <linux/seq_file.h>
 
@@ -114,6 +115,15 @@ void __init early_memtest(phys_addr_t start, phys_addr_t end)
 	if (!memtest_pattern)
 		return;
 
+	/*
+	 * Memory that the previous kernel preserved is not reserved in memblock
+	 * until kho_memory_init(), so it is still in the free ranges here.
+	 */
+	if (is_kho_boot()) {
+		pr_warn("early_memtest: skipped on a KHO boot\n");
+		return;
+	}
+
 	pr_info("early_memtest: # of tests: %u\n", memtest_pattern);
 	for (i = memtest_pattern-1; i < UINT_MAX; --i) {
 		idx = i % ARRAY_SIZE(patterns);

base-commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2
-- 
2.56.1


