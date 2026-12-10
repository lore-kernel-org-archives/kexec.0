Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 675DA606A691
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 20:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X/ApnirT;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=I5k+S4tR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:Message-ID:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OYBtjLeozlF4KpHleuImxHU73nkkxKUSU3jzuCQowv0=; b=X/ApnirTRuZljkIXMiTj1f43WD
	5I/I/1AL3FVblI/yH+QlmRUPySoKRoWPJqyKzAkaUPVIs2gzy9fIxyE4Ul6rvcO430cnHaMdKGvvc
	2IsQ6jW1DdbrN7iMSVTw0SjyNgJXKxY1Bzcplugxeb4qb1TwSbDsM1M5cVtx3I/9oCt0EwGmFHSGs
	ZHpQ55irSQv0AqrSalhkS0zQnUxpZioU1fBMc47SeCj6NDDeBAKyFA3WF0AYpTw08HK5xrnEfNxjK
	E7ilFR5BNOaTFJZNzY6aXtGNse831rS1gT9/QyBiYR53P2cYKmhFc9eAhSPZMIaXpKmcC7reZrYGm
	Yf3GCgOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkt8-0000000GYIl-0TXb;
	Thu, 10 Dec 2026 20:37:14 +0000
Received: from mail-yw1-x1129.google.com ([2607:f8b0:4864:20::1129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkt5-0000000GYHc-27na
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 20:37:13 +0000
Received: by mail-yw1-x1129.google.com with SMTP id 00721157ae682-8b4c2da74c0so1859517b3.1
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 12:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796935030; x=1797539830; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OYBtjLeozlF4KpHleuImxHU73nkkxKUSU3jzuCQowv0=;
        b=I5k+S4tRcZYRS7qsOhZlWvjhVKGRV4B9xi71nrTVa1BCzPvX9mCFX+uRJDT4LDRyA9
         Skd62XG1ypieUmg0yTfkGFuAlqp+B3i4D6MB2ywm7WKhrbKu9ZNGcqzeiXY8504XDMnF
         VW1AnHLuuZJ3sDSIra3Ho49jqUj06osOwir1I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935030; x=1797539830;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OYBtjLeozlF4KpHleuImxHU73nkkxKUSU3jzuCQowv0=;
        b=RzaVap6uIidqoLL0FBj+lyC4IFiV5n9d8JKx2mI48yOzdYwEMk80rzfd1tXK4ZH3fL
         dsEsiovaL/7M4++f276IPoAa9qqNykQo00Mez7jlX2zj6n28/swPzbfRW8uT+rFrwjjL
         yKsQbPLYxgRFY0xuJzOZg2cfqIb32sdGGf/X4Ov3IokK8mM4+jTFMyzNuynLYHWpunTo
         CpGRn54tKw5jPJWRV5wY/qKFB2xYM9Xjg/xVWkdS7pADXQTY6myZScivTrmH76sqKkBS
         N1qHpsy0DH93+SaSZB6OH4X3uMmjPUfpwLOEK8vdgSedVkdhFSH3ThdtJEjDzSbiSyfi
         Yadg==
X-Forwarded-Encrypted: i=1; AL+hErGUlNWDlti+St0/LEVlyiMVRjmdrVGL9Jz7B2T8u9zHanoIxBv8SWZQry1SxQLEoqkFG8PDog==@lists.infradead.org
X-Gm-Message-State: APuU4Z+OjRqB3c6KHMeoS9Q3i23Mbufsf4KsssfaXbsMzz4X6M+W8yhh
	iGZlm5jo9Dmj/UzWpgL00EVygbvHd+MehKdAdQltoHW94I6xynnPl7UjLQdelIekCnU=
X-Gm-Gg: AZFdTZdBknD+KQReRG7V11vpc0j6b36aKYFwzvyibxa76yPiU8Ai95kjk9EVz+2JJD0
	g2/OxbK4EtNeeZtU9mFb3+Jjo8dxp7H2992N916wDxJAjPxkWYq51jJ/dWzGevv7DvI44JosheA
	dQrQTaQkQmjlK/1yqKUED+mYb2bnfLE6rBdWoyDLnZMrf3hullB9GSkmBavtG2Q8gYT6zUXaD4L
	7HJkT53p9ZmZIL65Wl98iJ6qV2T+IMbu98fZ1m3aswAf5TOgX41H0vV4sh6clh4Wlr6zIsV68M6
	Sru/BiwyYYvSPQ3aFD8ugosFUyWqLiRKPUL8nrBxKvamPNiXhHDk44CoWRyu5pDA9ZB+obin6Tw
	/rtvFHvCE4jOAPv0ltKwMky877vlS3Qg8mhJ/NyJIdqIg1F0DwqyBVYmk8o9ZmIEw43Cx67nKX0
	GbrZCckXR34StMqcXkROrQIGd5yFpHw7N2Mq4UANgJkqkUA5W4IEoZDOYQSyUVUkiOBegbUZ74f
	w8aXofDTGRFgJMWISudEatFI/BPYsPbUTCb5IA9mRMAN20ENTfCt0DA+YF0MZOUlNqhDPIMWlCu
	ttuMKRl/g8XgX4w1oWfN91diOCdJomhq8pqd55eF1GZc0vAaZOnOAyr+hxrbO3PFaCcS/5WPnfi
	ogsl5ObkGYgRTX7O7Tu63By7hVyLz075z2/RxOYa6hyuynxWOU652hHXqAUwNlWArWaKtE9BJy2
	BYgtcfbgC7o59aDbzUUOFf2hrHoncv/qFVt4N5nzy6jNVEk4TxOiBZwlSTRNkUcpj+rRLMLBO0w
	KyM4x5lendDcScIfcs=
X-Received: by 2002:a05:690c:e154:b0:8b4:ce75:d141 with SMTP id 00721157ae682-8b75eb16cacmr730227b3.57.1796935029914;
        Thu, 10 Dec 2026 12:37:09 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebc71adsm948337b3.29.2026.12.10.12.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:37:08 -0800 (PST)
Date: Thu, 10 Dec 2026 15:37:07 -0500
Message-ID: <c290893412df36aae1ce31d2abc0e9cbefaf0f1e.1796934988.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] kho: docs: note that early allocations use memory without
 preservations
To: Jonathan Corbet <corbet@lwn.net>,
    Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Alexander Graf <graf@amazon.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_123711_583834_B055A0FE 
X-CRM114-Status: GOOD (  15.07  )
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

The boot memory regions section says that after kexec the new kernel
only allocates from bootmem until the page allocator is up. That stopped
being true with commit 14773e2aa4c5 ("kho: extend scratch"). Once
kho_discover_noprsrv() has marked each 1 GiB block with no preserved
memory MEMBLOCK_KHO_NOPRSRV, memblock allocates from those blocks as
well as from bootmem. HugeTLB pages that memblock allocates at boot are
kept out of bootmem altogether, and since commit fdd843f2be1a ("kho:
exclude hugetlb memory from scratch size calculation") they are not
counted when sizing it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
This is based on the liveupdate tree's next branch, since it needs
8bf088cb4aa5 ("kho: docs: update description of bootmem regions") from
liveupdate-7.5, which mainline doesn't have yet.

 Documentation/core-api/kho/index.rst | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/Documentation/core-api/kho/index.rst b/Documentation/core-api/kho/index.rst
index b09547e10ba2..92860ed1bdd2 100644
--- a/Documentation/core-api/kho/index.rst
+++ b/Documentation/core-api/kho/index.rst
@@ -47,8 +47,8 @@ Boot Memory Regions
 
 To boot into kexec, we need to have a physically contiguous memory range that
 contains no handed over memory. Kexec then places the target kernel and initrd
-into that region. The new kernel exclusively uses this region for memory
-allocations before during boot up to the initialization of the page allocator.
+into that region. The new kernel uses this region for memory allocations
+during boot up to the initialization of the page allocator.
 
 We guarantee that we always have such regions through the boot memory regions:
 On first boot KHO allocates several physically contiguous memory regions. Since
@@ -63,9 +63,19 @@ Regions that would be empty are not allocated. For example, there is no low
 memory region when ``ARCH_LOW_ADDRESS_LIMIT`` covers all memory, and there is
 no global region when ``CONFIG_NUMA`` is disabled.
 
+The boot memory regions are not the only memory that early allocations can use
+after kexec. Right after ``setup_arch()``, the new kernel finds every 1 GiB
+block that holds no preserved memory and marks it ``MEMBLOCK_KHO_NOPRSRV``.
+From then on, memblock allocates from these blocks as well as from the boot
+memory regions. HugeTLB pages that memblock allocates during boot only come from
+these blocks and never from the boot memory regions, because they can be
+preserved. Allocations made from ``setup_arch()``, such as the area reserved for
+``cma=``, happen before this and can only use the boot memory regions.
+
 By default, the size of the boot memory regions is calculated based on the
-amount of memory allocated during boot. The ``kho_bootmem`` kernel command line
-option may be used to explicitly define the size of the boot memory regions.
+amount of memory allocated during boot, not counting those HugeTLB pages. The
+``kho_bootmem`` kernel command line option may be used to explicitly define the
+size of the boot memory regions.
 
 The boot memory regions are declared as CMA when the page allocator is
 initialized so that their memory can be used during system lifetime. CMA gives

base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
-- 
2.56.1


