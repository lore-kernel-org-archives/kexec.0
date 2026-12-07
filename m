Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE0A606A32D
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 20:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CCwb+kTz;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bZwvH4AL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OyKVmMoIzNALOLlsNkDGwHY3UpeaNnrlEleAsyZK2xk=; b=CCwb+kTz/Z24ggJ/pGjQNmZi86
	9bttXWkwjE6lJhGb31ck6JhZs7fkqyM4AesZqJr9gnhuHhSE4ztLfPcn4bowugHgbsllbQLoMjdGQ
	iKTt1XUAU+FjfHV8ykxz6xCbe4wI8wKc3B/uM2xUHPkvxdKo9qxLqGZ6skoVqh378+MFlh5UsMh4y
	5RGbgbxwdYhIvmAABi28m6NyuPfyYyB0sOozB9hUbGKzxR8jKKOfrDChqGt69vXdTRMLIw3Kw4TiD
	3gxaN7IDD4lZqkge1X5RLDm9DgexdeNdVNfIT+QjAajVpz+7r2PRm+6cYua5vurEfiWrkWeBOkTA+
	cpu6LWmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafQn-00000007FDK-3hvu;
	Mon, 07 Dec 2026 20:35:29 +0000
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafQd-00000007F8a-0Ihb
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 20:35:21 +0000
Received: by mail-yw1-x112f.google.com with SMTP id 00721157ae682-8b4e2fcc300so34245327b3.2
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 12:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796675718; x=1797280518; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OyKVmMoIzNALOLlsNkDGwHY3UpeaNnrlEleAsyZK2xk=;
        b=bZwvH4ALR3f2GshkynkU0fX2j6zj1h85PDMdLdRSClGFdXFMfni3BUxnadQLrmr2u7
         fyU2A+EEmRI8XqgJaOoPWa3YofCaiNYLVBGXNKc+DvYvbuj3gVaS4WPln2DbPja/kj7s
         pZmm95xo/JU6GUNq06KfrK4ALOilfwom9k4fY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675718; x=1797280518;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OyKVmMoIzNALOLlsNkDGwHY3UpeaNnrlEleAsyZK2xk=;
        b=MhKCclkF/DntuinGq3jYPgcuuMoE6jGQoOtMB0NezxSnEBSx9UNlo2zSIpuxMq0+cD
         +i1MQ19fvw3WknlGQxSZcpBs+F+mq3azS4rE8/MoS2TDRrEFHGb4vNSK3DFn/pYcAJLi
         ipMwNf6eNu8+DLULdj/dfmJXUL0bIR8nTQ15QoBF0CIb0XXlONUpUkQjcjP7kZNuJFs4
         sD7iShBA7vfyTP5TzHSBP0Z/XAqA/jrNHRFHNLQYmO6jhek2X+HFy8kZLxgfk1Vns5A4
         0U2ojzkN9phVSQzWBvwEbgV9GPVknuTteGNf6SbL7Q12IRGGazzTBkmOtvE+zVKc/44E
         x7kA==
X-Forwarded-Encrypted: i=1; AL+hErEuUmwciyJvDA6HYGEgC77W8SUY2aVqj+e/CdUTCWep6mMM5Fc2YXVny5gfmrvhiZXQ/CcjTw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHOi+1n65lDdV3/pn2Etq4/vZIsjejfe9wJLQw9F3/+ftff6mGL
	oZpwKe+fENXMCFgJWb59woCr51w/m0BX9AW6L6QXLTW9owh5H07xhyszwaxprTD914o=
X-Gm-Gg: AZFdTZdW9Osz1UnaDQZLu/auKY5Et3ItFj6EzdOAR4PeNn7dKgmf49Uh1Z5UIH/o3fv
	Zg/gqVPoP/fJdtfscLKqhC/Nwe1YIR6D8b1FhA/tqnrSZkkUg+qtLlOSkhJhMVpGBYlt8XhxO8P
	Fbx5bMqcBulN0Iu3vpakt3XLXr9qAei6IhDTEMKmuXvXFYplBy/Ub8h8RvGxb2RxYWsms17af+D
	WpW/xmUi0u+ThI9NoJ40hQ0qT2rYSvtVfsg9LFNGx5va/2t2ZeuQMFqMDLhP38Z2x82wOQP5oIL
	xhxDvhRGbtAU2LTWJxtp9Rgr1Giq0fUYNC96UWZWV1Ec0C04qq5dP616oKkgsUYgLsH7G61yjjy
	W997SvNU/ZOJT65VlJLJXnPmAEO19OkNM+m8ZkBaeMcXh+5DmfRgDfsg/H04KCR8KM5VnJlB8OZ
	ec57hpXJccbKWG4qtJG4Z0PTrfFKXqVSrXLdFxzQCChnvEfSNsvPsmqMcZcBaY8+6ZUOE4J+S9l
	BH6utFU/SkNyW4GGeSowpOPvASnZoHpzZYfOgNPBria7tZ5uM7o3ZeXk8hKFzYumxhYggudRX8z
	kOV6Jii9WdAshwjRN/Qpo8vlM3zjN3V47sBW1MpX2iajdh58chjmao325UJOyuojMo4cSvoOfja
	vNKZg1Lqc1Cs41BCcv2Wz4qWth/Vod7stL9KJi/TZdHmFiT5FVJq/qU6yHepU1pSlHAtA1ofwyK
	D/a9/55gilPlOIzu0eNh3W7+iCbalpMqaCgPBDMRVmF3XveYUifSEREDykPmLOFYCEft1JCxcT4
	DG2le/Dxk/008BLTzf3kzk=
X-Received: by 2002:a05:690c:48c3:b0:8b0:a352:f999 with SMTP id 00721157ae682-8b660651c9emr41411297b3.36.1796675717900;
        Mon, 07 Dec 2026 12:35:17 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0be01771sm4926734d50.2.2026.12.07.12.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:17 -0800 (PST)
Date: Mon, 07 Dec 2026 12:35:15 -0800
Message-ID: <8f39bcdbac601d37bc939d43e62cd03588c5b10b.1796675686.git.chris@chrisdown.name>
In-Reply-To: <cover.1796675686.git.chris@chrisdown.name>
References: <cover.1796675686.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 3/3] Documentation: kdump: Mention that the crashkernel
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
X-CRM114-CacheID: sfid-20261207_123519_122609_68199CE8 
X-CRM114-Status: GOOD (  18.80  )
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

kdump.rst says that if the start address in crashkernel=size@offset
isn't aligned to the architecture's alignment, the space below the
alignment point is wasted. That isn't quite true even for s390, which
rounds the start address up, since the reservation then just starts at
the next aligned address and the memory below it stays usable. But x86,
arm64, riscv and loongarch pass the offset unchanged to
reserve_crashkernel_generic(), which actually has different behaviour.
It, instead, simply reserves nothing at all, which is quite different
from what the docs say.

So, let's document the rules here to avoid confusion and kdumpless
chagrin.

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


