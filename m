Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA0D606A6B7
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 06:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NkYwcWvI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pmt0rCN4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PyWeZ4tAjV1LLCRGh5bbS/NbW0yv9yPqXMXiQWSkpaE=; b=NkYwcWvIpW2LmnLu+hZIKtnhtw
	3dDA4IHiTRA9m8GFw8hw8zAK2PwVClWMwG3w1cAQYlWF1jqXzBIbtGMz8xUsP7DxTVMhPzHw63xxE
	W+l7AgUJhw7jUbZOfwC5aCE3XSIxO5idpwaJygeo4Dlfh9vqpKuGQHABMZd0hk6Ab+Pu1Umg3OF1F
	DCSRp7aEtKbYxchny88ui8W6kCvRrwkjcm2Ko3o05uAargS7ejlyAqKx2ee9DqSF7lSCFK9AYYMU7
	28mxcJq9SnknbLvX4CX3CPYsIyiPDFRnB8XNxgpFTv46z6c4L8mcahyLQyplVZM1yKZOKufWjfwby
	aS6mUR8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtwS-0000000HQ33-3n2q;
	Fri, 11 Dec 2026 06:17:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtwS-0000000HQ2o-1faN;
	Fri, 11 Dec 2026 06:17:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BA5AB446A6;
	Fri, 11 Dec 2026 06:17:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796969835;
	b=ug4Jm65CWkc84K0DKaznbvLc8ZXf8I7/al7ffAAOTDeTo819VUVLC9l5oiM5TsEf5bWp
	 Vh99riZivBsAvB9HO6U9pBE6jF19/qthEK7DinAyJ+dhTzo9M4d9aeD3Vpzwn4/xX5xi/
	 DzpN8FHJA3dDH1ez7YNV2rjZj0e7VOKR3p+PRPYHlboR/vAs1Gkbt0iaX3Mhs7dStcD8v
	 RWXFvWgmJGUxfSlTQmTFda8pD14jlBXZpnXNc42lmvh3LO1X6kwltqSx2ikG/wieT11nY
	 S4IPzRYkJhMAfCZCYMMkg0ZkzEyDqWDV85HTjM+tgKYXpbI1A764HSbSsWbE3yxlKdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796969835;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PyWeZ4tAjV1LLCRGh5bbS/NbW0yv9yPqXMXiQWSkpaE=;
	b=kSwG65a6/pA4ZYaJxW+jdplll5VBXZLwLRYf49HB5MbEpAzMRJFcyuwTyaa66s1AHojy
	 N6x/wKnCUacXVf14qlCE8KnDHKI+mP5mGIULxXWRyjKChzxOYvayRplT053X6PZcWIod9
	 OLXzJGpWkQTgZn0OsNoAH+7Z7hpFflwjDw54rSB4cPJy7TUSN0wAuR2LTDavjdhc6AduU
	 Fv03jaUTaahjp6DQBwXdU0cF/YP9y1fUbu0xYVQ5qTqj5T1avUi77KCi4yLSP1w4bX1zv
	 90DBAki82c/bpCMiWlrk5MMHyjIsyCS/tOwVnpVm1PKloxPscFD2BD4tpLvNKNBHOkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 063C51F00A04;
	Fri, 11 Dec 2026 06:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969835;
	bh=PyWeZ4tAjV1LLCRGh5bbS/NbW0yv9yPqXMXiQWSkpaE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Pmt0rCN4/iARhMvZ9d+Oz1eodgJ2Krx8UVzZTf8yr0WB/EYGGF9nNGPp5517qBk6I
	 nfV2h64ahZldLnkNPBJKJpdq+Iq3OxRsjXtaOMQPCi9rRTAKZAjriO5oOXAedksOTT
	 9279usXCw+W0oFwlAQ3FcAYx4BGNo/1f2xzAvykv3VGwAmuSLOrPoiWiOKw1Jn1Pq0
	 gdEl9RkljsCjGNWakTAL6PE4WqGL/JeGouqaS1CLqSGPZN56B8JrYdUX2IFvFKbeHk
	 IEyzqE4AVaMIaF5jPLkpTNHv9mNvffg6jl2XsesxsHQyKKNC9w9Q2aF8HzZoO09WAF
	 WCgoK7RGZsG8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7383B52557;
	Fri, 11 Dec 2026 06:17:14 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Subject: [PATCH v2 0/2] riscv: kexec: fix kexec_file with CMA-backed
 segments
Date: Fri, 11 Dec 2026 14:17:04 +0800
Message-Id: <20261211-riscv-kexec-cma-fixes-v2-0-839d5393018f@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGCVG2sC/yXM0QqCQBCF4VeRuW5ANzLXVwkv1umYk2ixoyKI7
 95Wlx+H/+xkiAqjOtspYlXT15TgThlJH6YHWO/J5HJXFrk7c1STlQdsEJYxcKcbjH0rpb/6Kly
 ko9S+I35DSm/N37a0T8j8PaPj+AC0/2OweQAAAA==
X-Change-ID: 20261023-riscv-kexec-cma-fixes-9bc69798a5cf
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796969833; l=1827;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=JavIJcK1fT1SpZ/bvr1Tl5ooUHXh5PPsLpDMWhllF1Q=;
 b=K+ILK+ZhcUbApJo8PVGNFNe1oF0Ox8w3FWzr9PZbmXeeDafFrf8Bo6VdvNt8+w9I8sbmsP2Ln
 9hxBtrRUp8AA/pzfqpYzHPqLT/P70Ek1OEmv2KxYkeBFXP/Lgs56zEr
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I ran into these while doing kexec_file reboots in a loop on a Zhihe
A210 board. Things mostly worked, but every few rounds the next kernel
would hang or purgatory would spin, depending on where the segments and
the DTB happened to land.

Patch 1 lets the RISC-V relocation code turn the MMU off even when the
entry list has no indirection page, which is the normal case now that
segments can be allocated from CMA. Patch 2 fixes the purgatory
relocations, which assumed a PC-relative low part always sits right
after its high part. Without patch 2, kexec_file is broken on every
reboot with a clang-built kernel.

The generic kexec patches from v1 have been applied to the kexec tree,
and the DTB reservation patch is in mainline, so v2 only carries the
two RISC-V patches.

---
Changes in v2:
- Drop "kexec_file: Honor the segment alignment for CMA allocations" and
  "kexec_core: Clear the unused part of CMA segments", applied to the
  kexec-7.5 branch of liveupdate/linux.git.
- Drop "riscv: mm: Reserve the DTB before scanning reserved memory",
  merged as fc91dacd0c2b.
- Add Cc: stable to both patches.
- Collect Tested-by from Kevin.
- Rebase onto riscv for-next.
- Link to v1: https://lore.kernel.org/r/20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn

---
Han Gao (2):
      riscv: kexec: Disable the MMU before walking the entry list
      riscv: kexec_file: Pair PC-relative low parts with their high parts

 arch/riscv/kernel/kexec_relocate.S     | 29 ++++++------
 arch/riscv/kernel/machine_kexec_file.c | 84 ++++++++++++++++++++++++++--------
 2 files changed, 79 insertions(+), 34 deletions(-)
---
base-commit: cdd490c34b760202b36e0d855a5aaa847a036431
change-id: 20261023-riscv-kexec-cma-fixes-9bc69798a5cf

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>



