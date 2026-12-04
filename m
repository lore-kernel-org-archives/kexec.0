Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73189606A333
	for <kexec@archiver.kernel.org>; Fri,  4 Dec 2026 20:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cPbMQonn;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HIvysMWe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DLVqDCbOjnlVnzKsGTr6e7C0u7P2XpTyfFvqRoQ/syk=; b=cPbMQonnKeCp6vG+jHw34DhZVk
	aeOGRtFHFfSY4PUbJt1UxioNqalQo3+BnisGSWlPrVEulUHvAUqh73G4BXaf3g8AhSzsTnWVDszSg
	tsj/Am5WbUbUoAdOabp0xmFYsIiWF/zHkJRloDfbfu1RLzC8wwyYrsmIJTsFFErzhgpVJCBYdoOc+
	zCvvBgXWWdjTxBvN2FLjY5HzUrEXjpsK4hA82y9PegXRPQtGHizO1lENdmOQJE5UaruJw2ARoC1Ye
	otEixoevVhZY3jR7/o3zRixlQzqzqI8HWEEtfaNnOiZA4RalktKFU+gNgbMQKlMcUhrRoWUBltfJl
	DpoZg2Kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaNI-00000001Ujc-0jbs;
	Fri, 04 Dec 2026 20:59:24 +0000
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaN5-00000001Ui3-3bd0
	for kexec@lists.infradead.org;
	Fri, 04 Dec 2026 20:59:22 +0000
Received: by mail-yw1-x112a.google.com with SMTP id 00721157ae682-8b5f67966adso12792387b3.3
        for <kexec@lists.infradead.org>; Fri, 04 Dec 2026 12:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796417950; x=1797022750; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DLVqDCbOjnlVnzKsGTr6e7C0u7P2XpTyfFvqRoQ/syk=;
        b=HIvysMWevhVDehLRKb5VEgOkruWI0zPmfwrYSI56VmVBoaC8jCXvdpOsz0dBrMh9J4
         /Lv0vE1xpmX1PU6IZswSbIDxCnmAXViiJcfBY2tv2D1fVW169myk0fPkycLlf9rNKMLA
         xY5sxYOMM7CQ0W2SnAfOHwZ59TZoPGfcQrK58=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417950; x=1797022750;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DLVqDCbOjnlVnzKsGTr6e7C0u7P2XpTyfFvqRoQ/syk=;
        b=CgcLuKFVQe3wZUR6CA9rbjO7ydRRtOjrhf8fpWdqKJGxSyXztPj+OQ13TLiNlztSFR
         mk2fdbnrk27qxtPmx0zRZovuN4uNrAh3Mm5YNqGZ0Rf0QnRcxZqkSot2k1IFW+KlHT8H
         mmuVh1qN+Hc78zjM4vniJdDxwsSksA61ZAH35OMNvHEtCkOn8zTOVG1kfrV6xbsDGIOW
         081VXDozxI5olKGIj/AiBM5nTP7V/gK/wgDxJF37Y7G61DKpQ+JMI9uEL3YDSAJgWqRD
         I8YfR1i18aJJqUNNxJYG98e9p2ogDBCc7J++LGtSye118NUwNxS8oNHzNyzNktRcRe/s
         BnVg==
X-Forwarded-Encrypted: i=1; AL+hErHVT9nGoyC3dEz2qWiU3yIdGMtQJ/BEm3nCKWHpimO9a/lSpjpr823bzURSm2qJEd4CJg8asA==@lists.infradead.org
X-Gm-Message-State: AB4q+uF8pnQBqd+6Bk9NfsBD95X/omGvMYX0D8MFT4iOlpx45oqtucbn
	87TU3R/YObR4GYEQcdgFcxd1eGn3/hZJwdx+ixZoRIv63v+RpSd0krqt1+2dHqI34KM=
X-Gm-Gg: AZFdTZdMkBa6iW0r9Uk2dhkSOWXcT7yiDcF101Ng3GMhQtoLkn6AB1fYRHmuWJsuZgm
	05aM0VvKfhr05VvK29yKrJiGlXAx2a5jDK904y+on9bYP6sXigF69WMwBuirEcy+SMjw/tsG5vu
	NyS1zQgUiJOmTWlqYXZXrm37sd752ux5Rk8xQCjxm9jpd96iVJDYExpGqEAcgICtGKmWjdYKmRI
	jhGkxHossqGW88vctU/RxFRONXKyx4l958TwCcwCEyT1oHEx7qMfQ5noLBhUSSa7JZHetvXMZZ9
	whXO+AADLf5XNOG72PIQ6e5Vc8saNXjxXZiXf8V0oUgK3mez7YH3eOdcGPMU3+yVXTf4d4Aywoy
	iHdCehFO4pDzzVb398/f6fHulicWEyibTXNG7DcMZoPZC2IrwNNRXJ4Jv6sJPLuo5HCYdlCi/0g
	aUZkkazHiuF+XXC72TimSubphupXMaLY+VKOzDFbjbhRj7NDgfep/eyR1EuJYDPFIt9mB44h28/
	79n1G0q2pXUqM7jwIGyfnYm/BPc6lHDZ1jiLs1bVAsUd3TL9uix0BePfH8UvzVdnK3aLsajRqYZ
	NGtIrn2FnuybtZS+o1tgOe9hNQyAjhgr1zSA4g5J2E3xgSO6hAQR4QKRiZcs/MN/Vti0ak+QHup
	iE8ohgSDvFfnQ8hi2amNtPVd/wML3OR71EvA0qE4ERe52QpAnEzwYejMMsnMwj41A08+x2Vt1U8
	aqzAuJVouqjPVr2bFjyqS3neT9G6K++t70taRYkRRX06guVe/3D8kaHxVCgujHGNg8yB+yIrnpf
	vXN4su7s3d0LuADJloQHgg=
X-Received: by 2002:a05:690c:6f88:b0:8b1:7346:f1a2 with SMTP id 00721157ae682-8b660d437b0mr19464947b3.28.1796417950568;
        Fri, 04 Dec 2026 12:59:10 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66042fbbasm14939697b3.3.2026.12.04.12.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:59:09 -0800 (PST)
Date: Fri, 04 Dec 2026 12:59:07 -0800
Message-ID: <75b211a9a4dbd50816719d1f5867d33259a4b662.1796416344.git.chris@chrisdown.name>
In-Reply-To: <cover.1796416344.git.chris@chrisdown.name>
References: <cover.1796416344.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 3/3] Documentation: kdump: Mention that the crashkernel offset
 must be aligned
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
X-CRM114-CacheID: sfid-20261204_125913_000091_02CBA633 
X-CRM114-Status: GOOD (  17.69  )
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

kdump.rst says that if the start address in crashkernel=size@offset
isn't aligned to the architecture's alignment, the space below the
alignment point is wasted. That's true for s390, which rounds the start
address up. But x86, arm64, riscv and loongarch pass the offset
unchanged to reserve_crashkernel_generic(), which actually has different
behaviour. It, instead, simply reserves nothing at all, which is quite
different from what the docs say.

So, let's document the rules here to avoid confusion and kdumpless
chagrin.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kdump/kdump.rst       | 15 ++++++++++-----
 Documentation/admin-guide/kernel-parameters.txt |  4 +++-
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/Documentation/admin-guide/kdump/kdump.rst b/Documentation/admin-guide/kdump/kdump.rst
index 7587caadbae1..7638881282aa 100644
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
+   addresses are rounded up instead, and so any space below the alignment
+   point is simply wasted.
 
 2) range1:size1[,range2:size2,...][@offset]
 
@@ -341,7 +345,8 @@ Boot into System Kernel
 
    On x86 and x86_64, use "crashkernel=Y[@X]". Most of the time, the
    start address 'X' is not necessary, kernel will search a suitable
-   area. Unless an explicit start address is expected.
+   area. Unless an explicit start address is expected. Note that X, if
+   explicitly specified, must be aligned to 1MiB (0x100000).
 
    On ppc64, use "crashkernel=128M@32M".
 
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..8a41b45b1e47 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1061,7 +1061,9 @@ Kernel parameters
 			upon panic. This parameter reserves the physical
 			memory region [offset, offset + size] for that kernel
 			image. If '@offset' is omitted, then a suitable offset
-			is selected automatically.
+			is selected automatically. Some architectures require
+			offset to be aligned, and will fail to reserve anything
+			if the alignment is not cromulent.
 			[KNL, X86-64, ARM64, RISCV, LoongArch] Select a region
 			under 4G first, and fall back to reserve region above
 			4G when '@offset' hasn't been specified.
-- 
2.56.1


