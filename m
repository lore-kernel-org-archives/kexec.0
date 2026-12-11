Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD52606A6B8
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 06:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kMc+c9cK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJsorCs5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HsafgIjOPPWgDIq6Qu8YiSRsVzUJkSmAcSWa+B9Wqmo=; b=kMc+c9cK3CnrdIvvv/BKU6s9eD
	KlSFgLt9sp32qQ1byq16O1loKcMNFFmGY1eEaZUXzJ6NpDqPxwxFTjJWo7JU/5YEwzAzusq5DQzmK
	149jKAnIm+3diZ9URk+n1S7B/NHMbcCHDVXf3wYd5NXXlGo9o0jMQzOnYn8vO5RHdi01HJN1b7ESA
	1W3YsHCxsXTg+/NoI1lt+L+ektjpbuUV0Af0gaiFmrbmwJ9+t9kkDPPfbbVaDKAKU8aQaG1YwW8fV
	63ADIXfz4uulJ0L/o+vYGHlCnyhICrOAvkmXh0DmPlMcz9Jg89asIlAhLe88HZhJTIPbCiLp2F8XE
	3aEPxRfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtwT-0000000HQ3G-0EVM;
	Fri, 11 Dec 2026 06:17:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtwS-0000000HQ2p-2p1w;
	Fri, 11 Dec 2026 06:17:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E7EBB41545;
	Fri, 11 Dec 2026 06:17:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796969835;
	b=rU3tprSwiHBQg8OJy5XmW65I7cnpGOKPJFocRqItgC75GeD8T9XGoQT6gHEoyW3NLls1
	 3R42aVhhi2ChHLZNOg/+UNvUagFMLi575UgXBjSVNM2rKNJzUSEZlJ0hiK7LF9ZnDO33T
	 SYGXy529DOega8MEaGkDeqIg8KbG6y+vtJbe+Oq6ZTK1jmDZ7obveG9zZwb1Ytn5UdA6Y
	 la3/+CLjzwFe0PhTnzoobH3d6JmZqzQQSPZMM8Dusqb4AwScqWgLKSYJTSUw0MPqAWfDD
	 EoBmRcVEzExyALUpE2Od7t0Bu+9ENTpBDXDmQBTYwgoDcrn/3zW8v8e6Ke32lErEnWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796969835;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HsafgIjOPPWgDIq6Qu8YiSRsVzUJkSmAcSWa+B9Wqmo=;
	b=Iev541uvtyNdm+lbt9+KTzRenzX1xyI6dasLbVLOMTeyK/Bg07oJSRmnBweyMb/RR1PY
	 M8M1c6Hgo1WHcDeHK/OedLA6ti8YcUrvnUcd+CnpYBC/r/gOsrDjy/hRWljDCJszQpZ+J
	 XrZ169B7ZJS9gxiu1DG7UmTQDHF8mm0sA/xphRykVRIUis7uJSfbq7uERyN4S8wl6eRSO
	 gEIDfa3OXf1EIh3gxlZpq9A7V70ZR1bzxvgp6dnqlK+jm4Jdgg1EaotqE7YIWI6vLZlV5
	 v0EkBtxfQiU8OryJNJ0dzJ7ZopMIjH335lokTj7YyLfCRHLRnp2J5pU3QiVr4/Pvaig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 29E441F0092B;
	Fri, 11 Dec 2026 06:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969835;
	bh=HsafgIjOPPWgDIq6Qu8YiSRsVzUJkSmAcSWa+B9Wqmo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AJsorCs5JznA/yacUqx0ZVp8Hf23OGs4nmrSIg/Jm2UyJ2PwOLPlrbOR3mRH31olI
	 BzysNEE8t2RZJuuRykWrTnAOULL93F5owpdADCYdyEZSUww1X1i3VMG1Q4IF4WotIK
	 ZlBR1WZXu7wpf5CUOxxo+3n5vOzVQIIcL0U/LeOAkHBu6b79Dz8Ehe9OSf3zb/aIS4
	 TD4ovo3nJyNP7EddHO/DxujuFaePOa/xhYVU7u/bYJdFE5suV7nqlL3N+jvpHc6Kej
	 OjxRl9uaFlttngkhOOjYYfAxIYJFLC9YHZoiY7xYahFVDuPADI15DejNm2MNsVNOfJ
	 NcCie87Swfx+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A35F25255B;
	Fri, 11 Dec 2026 06:17:14 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Fri, 11 Dec 2026 14:17:05 +0800
Subject: [PATCH v2 1/2] riscv: kexec: Disable the MMU before walking the
 entry list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-riscv-kexec-cma-fixes-v2-1-839d5393018f@iscas.ac.cn>
References: <20261211-riscv-kexec-cma-fixes-v2-0-839d5393018f@iscas.ac.cn>
In-Reply-To: <20261211-riscv-kexec-cma-fixes-v2-0-839d5393018f@iscas.ac.cn>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Andrew Morton <akpm@linux-foundation.org>, Alexander Graf <graf@amazon.com>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Baoquan He <baoquan.he@linux.dev>, Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Li Zhengyu <lizhengyu3@huawei.com>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Yao Zi <me@ziyao.cc>
Cc: linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Han Gao <rabenda.cn@gmail.com>, stable@vger.kernel.org, 
 Kevin Hilman <khilman@baylibre.com>, Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796969833; l=2537;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=Hd6yoP5xmwpUMhFgKB/wNOxdIeh5/nnyNJWh46VZU+8=;
 b=oZvHyXdicSbd4SBl6Inc63Bh8cARJAnqKo82zqfF/n5zPripcF8Xo/XYI1E47qr7e14Ci38ZU
 vJrndtP7iQaCfzmaeT6rnVLPsYEF6UPUbMJxkkDIHVH2EabRQnmAKc/
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Content-Transfer-Encoding: 7bit
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: gaohan@iscas.ac.cn
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

riscv_kexec_relocate() only switches satp to Bare when it meets an
IND_INDIRECTION entry. Since segments may be allocated from CMA at their
destination, an image can have no indirection pages, and its list then
holds only IND_DONE. The relocation code jumps to the physical entry
point with the MMU still enabled and loops on instruction page faults.

Switch to Bare mode before reading the first entry, converting the list
pointer from its linear-map address.

Fixes: 07d24902977e ("kexec: enable CMA based contiguous allocation")
Cc: stable@vger.kernel.org
Tested-by: Kevin Hilman <khilman@baylibre.com>
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 arch/riscv/kernel/kexec_relocate.S | 29 +++++++++++++----------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/arch/riscv/kernel/kexec_relocate.S b/arch/riscv/kernel/kexec_relocate.S
index de0a4b35d01efcc6b904fadb29eb8ae25da3df7c..419b566005507656deaec0f1a63c060fb6f5d590 100644
--- a/arch/riscv/kernel/kexec_relocate.S
+++ b/arch/riscv/kernel/kexec_relocate.S
@@ -34,24 +34,22 @@ SYM_CODE_START(riscv_kexec_relocate)
 	csrw	CSR_SIP, zero
 
 	/*
-	 * When we switch SATP.MODE to "Bare" we'll only
-	 * play with physical addresses. However the first time
-	 * we try to jump somewhere, the offset on the jump
-	 * will be relative to pc which will still be on VA. To
-	 * deal with this we set stvec to the physical address at
-	 * the start of the loop below so that we jump there in
-	 * any case.
+	 * Switch SATP.MODE to "Bare" before reading any entry. An image
+	 * whose segments were allocated from CMA at their destination has
+	 * no indirection pages, so its list may hold only IND_DONE.
+	 *
+	 * pc is still a VA here: set stvec to the physical address of the
+	 * loop below, so that we get there even if the next instruction
+	 * fetch faults. The entry list starts at image->head, in the
+	 * linear mapping.
 	 */
 	la	s6, 1f
 	sub	s6, s6, s4
+	sub	s0, s0, s4
 	csrw	CSR_STVEC, s6
-
-	/*
-	 * With C-extension, here we get 42 Bytes and the next
-	 * .align directive would pad zeros here up to 44 Bytes.
-	 * So manually put a nop here to avoid zeros padding.
-	*/
-	nop
+	csrw	CSR_SATP, zero
+	sfence.vma
+	jr	s6
 
 	/* Process entries in a loop */
 .align 2
@@ -70,8 +68,7 @@ SYM_CODE_START(riscv_kexec_relocate)
 	andi	t1, t0, 0x2
 	beqz	t1, 2f
 	andi	s0, t0, ~0x2
-	csrw	CSR_SATP, zero
-	jr	s6
+	j	1b
 
 2:
 	/* IND_DONE entry ? -> jump to done label */

-- 
2.47.3



