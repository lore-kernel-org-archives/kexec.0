Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B7B606A335
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 21:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k8RhEnyk;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=e9allE3T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kB60IkJxWTg3orp33zt7wM12zPOIaZYyvyPQGJ/QFW4=; b=k8RhEnykBM5vBTF+h32moMoYbi
	S9ziFb1QMCncT5oKAW2DIwyPgvqqwujP4F+WsEAg8gRYzLGyxnV1JwnAt16K8mrMgOsmeNg/6SVfP
	GlrVAKM5SzGHVen0KFRbqMMOV/4ThiOFXmkXHXZB3AV0wzi9Yz7nXNYoU8iy5HB7ZD1NFrOjI4NN2
	y9+2xdT4fdTUT+pI2RGHaChFSs5ul9MDKAbgd7nm+CpOq4nHrhJWUUdAgjuY4A8qkMuEPMRLLftPX
	ije0NVGep7ycEx6TFkv473k6awENlwc9QGloUQjNOFTIElIg3FcxMlxzRgvJtTThoG8ZZMJYMhzzj
	mW4lSWnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2tL-0000000ARKS-3Z6w;
	Tue, 08 Dec 2026 21:38:31 +0000
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2t8-0000000AR6l-1YVg
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 21:38:19 +0000
Received: by mail-yw1-x1131.google.com with SMTP id 00721157ae682-8b30cbfa628so2631307b3.0
        for <kexec@lists.infradead.org>; Tue, 08 Dec 2026 13:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765897; x=1797370697; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kB60IkJxWTg3orp33zt7wM12zPOIaZYyvyPQGJ/QFW4=;
        b=e9allE3TPjKoVfPCPrYQWBKPpPG7w4AxNMAjdQ6K9Opmg1BwXwL122BSEAyhApRL08
         2A1gyFEHptspKstiBWr9c/JYgQPIPASiinnPuTWv7k+UtVsPW0LBcti2cvfrnyrAytYY
         dBeXG2Qq+TCUg5if029aQ2BG2nBbURSP7A14s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765897; x=1797370697;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kB60IkJxWTg3orp33zt7wM12zPOIaZYyvyPQGJ/QFW4=;
        b=yu5Xx5P9gMpPC/HhybVU+vGW6uL1oFmucMCgliLaCeOvmwOX0aZdB/bNgCLvEnUXZ5
         y2FY6zlnbbXysygWs3m77pbMrbkN9JS4Tp+PHB2YIgmOrTz7OPtTHI+oCqJbwKir6VVV
         xMb75i197HrR6MvzFFT2y+F9CWz1GBV4A3UvetCki69yji79Xz3ZZvn3PUAAcNxHoBP4
         agAgtX4FJ2cuO3tqG3WwaXDXHNgS8mxqbRnUFPibHiW/hgxoxPgMtlRlHvQQcLmN1rA4
         bK9TbK7KyRGssdJ5eRD9sK7kGq2hE9MKwgSvo7wCNMxZkfUhWuiEsCxbyYGJ4fNXDWCw
         JArw==
X-Forwarded-Encrypted: i=1; AL+hErHHcQjfra7mym5K0fAkCUv0R0SpJ1H0hio8ss5hvB3GLfuXDbZrMHexauZ1WjVzfo0Pj4se5Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uEXn7bumHa/cv7kyB1RWmYcotrq+5rOReLsqQP8fsbX6WwFYK5h
	v+bRD+WU6QqVFC4a7KD4s3jlYp96J3NKQ5ezxp0NYhsHIgGQqttGQ/0yvOFJR4Yd4aQ=
X-Gm-Gg: AZFdTZfmzDPzLHMzPIGqUhrd+W+0noYOn1x0fMkdG0+T44yoOwPc+tkpUqVdB9Xhzly
	Wr10qn1Bw3W+BrMAXOvDaZwc92OGaGmZwXBtjncEkc+FMD3GKgJxrX4NzBzQPwc96VRMhobu8OK
	ugSqXn9o0iKEwc/q8S95N267ZQACe+PjMkPJP79h78GJ05pNT+dFbgfgerHSwULhVkFdG0aMZzD
	ENDkHxaMSPSap6GwDNXEWHw2OMZdefEKnh2EarHe6d08xUWNaOqzUlA8OTU2uFwPJzgdghneeH1
	OnKervWqnfuJEYgNSMpv03fxpExq98nmvtkt8exfs9fQ13vjuwP31+JWq4BFM3hNPnxOUX0gDW/
	JH8qo0/oY40TmTJPPZOdoas7ZL+75oRTayEQEseeB+jbUbliFJhmgrp9uXd0oZLlfZSXvQJ6JJs
	E/CqYRmfRkuTI1XWEkyqZQQ3QESecZzDZXO2gBkKs3k3KHTKijAs90y9kzHcaFBAPv5aAj99CiR
	4c4NntwBHvAbqqUNyc2Fnx2Jg2o7YnEhHzVmkQSuTrZz1zZ16/CBgDINQiMxpbvmMeEer/oni6h
	CkGQE7HPU3H4so6bBUpRMps/ReMVHiBWBpflLbTpkCiUmEET7oFUku6M/i+uGl2LdtZe3vdy39h
	P5a99ePLMkEhp8G6MeqpNadNARtJRllz5qNaaTq09Vw6tFCb1iYefynTpRs0gtLXT+d0+IE7Ise
	/FUvdFTzL9AWkh1qVXV13SPs6GVlLYVDRJWgAvpD7XVqc/+mY/6o9r779yuIY7r7p3RwJ7h5FAA
	JHt0oSdWfT8+Jmp5/g=
X-Received: by 2002:a05:690c:4342:b0:8b4:e51a:c4f7 with SMTP id 00721157ae682-8b735b8b5aamr2049767b3.60.1796765896831;
        Tue, 08 Dec 2026 13:38:16 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm1530087b3.36.2026.12.08.13.38.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:16 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:14 -0500
Message-ID: <2eca4e934dd7aabb5f39e80e8f7b2b2f55e76572.1796764253.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764253.git.chris@chrisdown.name>
References: <cover.1796764253.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 3/3] Documentation: kdump: Mention that the crashkernel
 offset must be aligned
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
X-CRM114-CacheID: sfid-20261208_133818_458979_49C46A6A 
X-CRM114-Status: GOOD (  19.24  )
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

kdump.rst says that if the start address in crashkernel=size@offset
isn't aligned to the architecture's alignment, the space below the
alignment point is wasted. That isn't quite true even for s390, which
rounds the start address up, since the reservation then just starts at
the next aligned address and the memory below it stays usable. But x86,
arm64, riscv and loongarch pass the offset unchanged to
reserve_crashkernel_generic(), which actually has different behaviour.
It, instead, simply reserves nothing at all, which is quite different
from what the docs say.

So, let's document the rules here to avoid confusion and a missing
kdump when it's needed.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kdump/kdump.rst       | 15 ++++++++++-----
 Documentation/admin-guide/kernel-parameters.txt |  4 +++-
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/Documentation/admin-guide/kdump/kdump.rst b/Documentation/admin-guide/kdump/kdump.rst
index 7587caadbae1..b0c270ba66e6 100644
--- a/Documentation/admin-guide/kdump/kdump.rst
+++ b/Documentation/admin-guide/kdump/kdump.rst
@@ -264,10 +264,14 @@ crashkernel syntax
 
          crashkernel=256M
 
-   If the start address is specified, note that the start address of the
-   kernel will be aligned to a value (which is Arch dependent), so if the
-   start address is not then any space below the alignment point will be
-   wasted.
+   If the start address is specified, it has to be aligned to a value which
+   is arch dependent. For example, it is 1MiB on x86, and 2MiB on arm64,
+   loongarch, and 64-bit riscv. If it is not aligned properly, nothing will
+   be reserved.
+
+   However, note well that on some architectures like s390, unaligned start
+   addresses are rounded up instead, and the reservation starts at the next
+   aligned address.
 
 2) range1:size1[,range2:size2,...][@offset]
 
@@ -341,7 +345,8 @@ Boot into System Kernel
 
    On x86 and x86_64, use "crashkernel=Y[@X]". Most of the time, the
    start address 'X' is not necessary, kernel will search a suitable
-   area. Unless an explicit start address is expected.
+   area. Unless an explicit start address is expected. Note that X, if
+   explicitly specified, must be aligned to 1MiB (0x100000).
 
    On ppc64, use "crashkernel=128M@32M".
 
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..91592d86e998 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1061,7 +1061,9 @@ Kernel parameters
 			upon panic. This parameter reserves the physical
 			memory region [offset, offset + size] for that kernel
 			image. If '@offset' is omitted, then a suitable offset
-			is selected automatically.
+			is selected automatically. Some architectures require
+			offset to be aligned, and will fail to reserve anything
+			if it is not properly aligned.
 			[KNL, X86-64, ARM64, RISCV, LoongArch] Select a region
 			under 4G first, and fall back to reserve region above
 			4G when '@offset' hasn't been specified.
-- 
2.56.1


