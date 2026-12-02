Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE29B606A323
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 09:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tA6kbenw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=dpxf/2gp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e6sTVhlx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7AM9anHABUyjW01W2EkvUFMeeU47wKCwrYw4qy5GYPM=; b=tA6kbenwpdre40
	vhuDLCxn++/4q/tQNZOiL11KqTkcSqAg36xkDgAxOMPM0ED2fDkabghBMon8wVJSVk2CrGLx3hnsv
	YUjEw0fWzT2lPNmHSKagDsa7GDu60SIFy4jcBmIgO4nhBoiYbPeGyUJCMLslEoMJS8H6UZtwIIYnZ
	R5iYHT6kh8cSQlwW1Je/CgqVFA3qBiFRX5XK2P5t6x0nVjpEz7sU8iN+R2l4KcM0jyds4iXS0kZDC
	oO3nhWu7ecIpNFYLX0jmCHIY4Qn7ehcxD7FUXbyayf4fnVMu9RgTRvW01xTrAW2idiYTm+02F3fmw
	79mV879ZyKNicrVQilxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgP4-0000000AmgW-1wGX;
	Wed, 02 Dec 2026 09:13:30 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgP2-0000000AmeX-2EGA
	for kexec@bombadil.infradead.org;
	Wed, 02 Dec 2026 09:13:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=7AM9anHABUyjW01W2EkvUFMeeU47wKCwrYw4qy5GYPM=; b=dpxf/2gpND8HW6xrTtfFdOTwK/
	yTaTekwp+qTYrkUGXbBfYV8JYsm573+nVZbMWYHbu7dQ4oC0gCd4DIA8KopXUs84Q/zJILPNplhI/
	Gt8X5dFa6aXcfhe6Aw2y55tWEWBof5d3tfkJJhH/UiM410YotAMQgNm6DabVltLdarYJ+W04soc0x
	VcH1Zro3SYos4hiCODcuU099MSaJNtlBDvN5tVg8IxxCCMI0e6vsE5HlnKzJt+9L4pqY6pUkUpVxy
	IkWgXPMhIdpt3mOV2YbSk0JNruJ2fS7/DjAgnBcW0sUKu5Zws9yjyi2D/Kgee2w/2cukIuP1IPSAc
	QeNNPuBA==;
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgOx-0000000C3rX-3gxX
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 09:13:25 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-cddc250d815so5009636a12.2
        for <kexec@lists.infradead.org>; Wed, 02 Dec 2026 01:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202801; x=1796807601; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AM9anHABUyjW01W2EkvUFMeeU47wKCwrYw4qy5GYPM=;
        b=e6sTVhlxVw6v2D+mOmYvCzQppwxt1oDTGXRpBtoOP4Vsoy7WYQ18S/dP2UBhOHn/7q
         TGoqAqCJ8hTfKrLiIacbFAzkNQJZ39YTV3OXhWG/b21kXqayYXZw9ZxHL9ENw5arr6hA
         1630Uy/JkMSJA6i1amvF88NVKr6I8/2EthihKgvEBP/ZtsTEV8Vw4d+oDI8fVAfLoD7p
         AEzbZ9wQV7rpW3OOudbeFfI3cU0LRsELa2wH2/unviXMtucjSY9czxXvRlqEJBxrGWHG
         tXUbNsgF49K2U9O5jRYYIe3rUqt6U7Yd4Qeo4A0LeXl2uA6Z/rF/Lr9j7FdFzUi5hDup
         vJog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202801; x=1796807601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7AM9anHABUyjW01W2EkvUFMeeU47wKCwrYw4qy5GYPM=;
        b=X5XhkZTAnZ8Q4JMSHGd31fmdH63q0A3Aetj4mrTsEk3IaIY3XpxMwbUgJmXddE6fl/
         c5dU/2XpXd/jBQ9O6jk1XAm63Sx/85hIjAAW3sTuDEC6KEjau495TeI1WG444QXfh3jI
         UhxLIHtDVL15Zuyta0/DZVeHKGKgfLvACwCcVOPiCDxPG7zh28fVHawgyoRuXQ7K5Mbn
         pU/Am8wkjDNLWc8oYZ8g5Y6BfXLWTx/rnebueG0XrLqUQmRZmE7P+9D4Ey4tFh5Lu0Us
         xXNRNfhAVdJE37mK1ERFSAv4AS6xysky1EVg1382rxsDsMFsb++4Jte+guo2B3BYAuPu
         kYfQ==
X-Forwarded-Encrypted: i=1; AL+hErHOlw6DwH2VhpolhivEiNhIsszRVUYNbq8whpm6tSaYX1ZhHsIF+cVYGxHWjtCvoSZl8Dkbzg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/LXtj0McSQVU3gW+D4gXU6tKqwaT+LUJSfSjqEdE+0LBpre1du
	bnBv9cuBpG2cNDZBPB8vdCq0LuGHNtqvdadnGsAvVyilGePMiOTryoV/
X-Gm-Gg: AZFdTZfghdjitVvGxgN68mTzsB3iooabaeu3477GJpG0LVWM+FCo/ik1yo6ec9mgIVm
	nPmVkEmIX/DZIGuOYttTYddX7JEJHvQswbgUNjqgja6QssbfES+VUY1xDnJQnh9WK+YocuQzuQ1
	+kP+sgC/iY+8XVe7gMQJBiaBK5JHB5JiaIYGurRQC3H/Jivk5xF/fapsBjtPXz++8V/YYc7BGH2
	mUffAG+2tKp98o+mK6iVpZfegLOHDtpe+gWVMVRomQ0qsZwHC/ZWfIXFxzO6uZyZcgAEFehLDPd
	PqpF5s0or9gvEeempIi9qhLA6IuKoheMY3MVc0MAxQx8PE5q9D+uBTRC6oQ7++kbtev0l6jkvrm
	iaq2Eonr+5Snmd0jGNPKObz6b4nN7r/VisNMPyt9qDEiR3PP8YBi+Gv2DmgxcWSekoB9F4mLI0i
	Vc75V76AdhqB26YSn89s0h66boR+Cu2kk07ebEdpB/+isgf3Xmyhv28hbEEV97VnYzxYReosRDJ
	MNDnhy6amD5AY7X3Fo/TLxRGlMBF+7mEkvLK6xDrbVeQvrTgTgMmw/i0yXdvKwPEy8KTm/192l2
	q+rb7UbOoTbqeLULDCDJMgBIRmbvG+jHLR2DwnRaVOh2IQW5UM3SFFvTxQ==
X-Received: by 2002:a17:90a:e7d0:b0:3ab:2737:3392 with SMTP id 98e67ed59e1d1-3b41c95fa25mr39527699a91.53.1796202801044;
        Wed, 02 Dec 2026 01:13:21 -0800 (PST)
Received: from mi-OptiPlex-7060.mioffice.cn ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65347467a91.16.2026.12.02.01.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:13:20 -0800 (PST)
From: Wen Jiang <jiangwenxiaomi@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	linux-mm@kvack.org
Cc: Barry Song <baohua@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	David Hildenbrand <david@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Leo Yan <leo.yan@arm.com>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wen Jiang <jiangwen6@xiaomi.com>
Subject: [RFC PATCH 4/4] mm/vmalloc: page align huge vmalloc sizes
Date: Wed,  2 Dec 2026 17:12:12 +0800
Message-Id: <20261202091212.363755-5-jiangwenxiaomi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_091323_928906_049CB4F5 
X-CRM114-Status: GOOD (  14.19  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wen Jiang <jiangwen6@xiaomi.com>

__get_vm_area_node() rounds the size of a huge vmalloc area up to its
mapping size, e.g. a 2.1MB kvmalloc() on arm64 reserves and backs 4MB,
wasting almost 2MB of memory. The rounding was needed because each
huge page allocation filled a whole block, so the page count had to be
a multiple of the block size.

Now that the allocation falls back level by level and each level only
asks for whole blocks that fit the remainder, the tail of an area can
be backed by smaller blocks or base pages. Round the size up to
PAGE_SIZE only. The alignment of the area is unchanged, as it is
passed separately.

Keep the rounding for VM_REQUIRE_HUGE_VMAP, which must be backed by
huge pages entirely.

Suggested-by: Barry Song <baohua@kernel.org>
Assisted-by: LLM
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
---
 mm/vmalloc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 5edc6bd20969b..f5d9f61892b2a 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -3313,7 +3313,10 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
 	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
 		return NULL;
 
-	size = ALIGN(size, 1ul << shift);
+	if (flags & VM_REQUIRE_HUGE_VMAP)
+		size = ALIGN(size, 1ul << shift);
+	else
+		size = PAGE_ALIGN(size);
 	if (unlikely(!size))
 		return NULL;
 
-- 
2.34.1


