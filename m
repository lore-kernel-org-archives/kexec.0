Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC62606A335
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 06:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HDOD9IBO;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=kdMRnXQN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gxm4TUtDPr2Tmaanv8CeJf04yN/dUs2nio1wPq819cw=; b=HDOD9IBObLza6YeH4SViJQJaw/
	KpoU0aXLd1GhAXGdzoG3aZ6TqQy0SnejCg+oEoHA9BezNOHlkiFy3XXQ7cmdbsoGb6QsNIAg/VCYG
	1NbWkeL33LD6QgNsVc0UZq0vZOLCrr7/N8EHc166uwtTikZB9wHs9gMXqx/CFFBv4bkz9aeuN6/KC
	9DewNjDrj3d01WdX/63z7KLxSfRhUlAndpUm4Rue7DlQst/A9G4iVToWJ0fZTZroJdlH6TbCWLJxY
	nFUsk+nNBfFnPJLEDFy519ehM6NYKd+wQ4Fyvllln1L3PE4tPKJVU10cB+PrahjRn3FUQwlXI3fIZ
	/0gcC8aA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdt3-0000000AP54-3fji;
	Wed, 02 Dec 2026 06:32:17 +0000
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdt0-0000000AP2j-3K0l
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 06:32:16 +0000
Received: by mail-yw1-x1134.google.com with SMTP id 00721157ae682-8b4d26094beso108808567b3.1
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 22:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796193133; x=1796797933; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gxm4TUtDPr2Tmaanv8CeJf04yN/dUs2nio1wPq819cw=;
        b=kdMRnXQNgUjzQ6qggJPDfuY80stGiIIuS+cDgNd9iU1kRdszeOTpSi8h74NX/mDfJq
         Hby0eZpbLNcHDkoDhrJXjOzST3QxGv+v76UHY20ISMhoE06y3rI3HAvr4tmIl+REAHMa
         zX1sNibRjPHm8DwN2Lg0DtYxPxA1EQZjNKCVk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796193133; x=1796797933;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gxm4TUtDPr2Tmaanv8CeJf04yN/dUs2nio1wPq819cw=;
        b=insSsI7/sFlOiTRISatR2OJMxZwZuzDzs77Ts7U5R5GzO66DefAsfmHEFJkzUgsRQR
         aOvGp7//ONu5y3ocb+ZjFZluL/PklBzIkMktn0Ujmv0L4uGSx/tWiYyoO3xkxVGammS/
         2yWBxk7cHEIG/i2jco6Bcw5JMjsgK7coJQmmCr+dKGAZvzv7H5P4BtjRsKjrg7gZQXC9
         Rp1dGnfuJcw8DyvD+xu14PAUfMDd35efac/7yzjyOXWnXek3hl5hHV2PW96HslX5MSeN
         i3Ngre2q4OXE2WavUk1NFmZzdRBlqBS5dlI/vyKz80Pk2Us83P3lqN2POTNEnfZ7PqGd
         fNFA==
X-Forwarded-Encrypted: i=1; AL+hErF65H3nJ3EBki0zPz+p52zFfnP7xxVQkj5nelegwtZpL1ZCmvyTx2cqzFHAB6k0s7rCrh3VWg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8NjUs1hqr3a0yBz0tg+oDZbQptCM0oiEyvZ3sLwzKtOqCaXBcg
	8GTQ3t0UFnBD+IL+W5EaQzBc6vSBlxWVn4GIyNKY1aSSQA3zlKIsPChNj0aJ8pDYZIoFOFgJn3N
	CCqJs+KfTDR9o+As=
X-Gm-Gg: AZFdTZeCTlNvRFuqgfSpvmNpvXzovVL4dnfMeNCDvyYVLHVFOvlaXqu30WzHEKGV46x
	TrsJBQ64Bfn2qdbKBbywFYdRQEUpVLi+7mymUsF/OzCNY1x11Pj4JXgblIrnO96ukdnYG6h4kG5
	U2npfWLJRlc0gHH8eZiJyGce4DN8KEQFDydF5F9QczWuRSyVjpAC19zNVT1xeA1UyvxjDWdApl8
	5b+wDCiVXqe8sVd2csOR66Z8UFSua0o1F2DcYEm6gid0A8PQstZ/cCwRAyZRXs1RClVcB5qQ81I
	2u4J3s5thBgeD3GyzpM5hT1KYwvhUhq83hM0wNS4YVuMLutbD2Nf68v7IfrKjISfKa+ckqITIPv
	12eaMOe6HlbHokad53XYXBJnR2mxlYI/caoTBd7Xm3pNpvaiAyEW2THvffaT+1Miacipt8zhUP8
	CvholBFPW4TTRH5gDjJaWk7l67ML8232s3QBaU3aWEaQsfaBAare72JNeSb21bJ/uF8RHSxvisV
	XHtsJ4d7sDcpBDvsMKbS4OM1XdcoqXg1r+WVFXZoJwHpuAYbqg6P7SWdgCAlSFIludWs02V5fS5
	bjB+cY+URJPCgSV9XLKvZk7WtDetfvhvNBJFxBd/S/NgEQ7oD8Wt4ArxQDmOAML8ZzkpbbcTSgy
	MAdqZKRG2xnug78dtyzD51aL/J0szSm0DRl9WJaP3UGKOfRJypfXJOdvbHbN0vKCxh5E1cPdpuJ
	FLuJ0OQQZCvqVg06rlA2kW+nMWlBOUqBrux23d2JXp1JQwXpYMppmAc6n1hibFDctEQVUc322vv
	cT6blnWHSgPmrdapt6vaic=
X-Received: by 2002:a05:690c:6182:b0:8a0:76e8:c738 with SMTP id 00721157ae682-8b5201f370cmr173902487b3.0.1796193133469;
        Tue, 01 Dec 2026 22:32:13 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5201bb6c7sm153849427b3.6.2026.12.01.22.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:32:12 -0800 (PST)
Date: Tue, 01 Dec 2026 22:32:11 -0800
Message-ID: <58bd4ca045b33b71cec8509e893f4ff81e372dc7.1796126791.git.chris@chrisdown.name>
In-Reply-To: <cover.1796126791.git.chris@chrisdown.name>
References: <cover.1796126791.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] kho: drop the handover if preserved memory can't be
 reserved
To: rppt@kernel.org,
    pasha.tatashin@soleen.com,
    pratyush@kernel.org
Cc: graf@amazon.com,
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
X-CRM114-CacheID: sfid-20261201_223214_844198_7F58E70F 
X-CRM114-Status: GOOD (  20.47  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kho_preserved_memory_reserve() reserves each range of preserved memory
in memblock and marks it noinit, but ignores both return values. Either
can fail when memblock has to grow its reserved array and can't find
room for the new one, which is unlikely but possible. The boot then
goes on as if the range were reserved, and two things can follow:

- If the reservation failed, memblock_free_all() hands the range to the
  page allocator with the previous kernel's data still in it, while its
  KHO user still expects to restore it. A memfd preserved through LUO
  can then get back pages that belong to someone else. Oh dear!
- If only the noinit marking failed, the struct pages can be
  initialised later, wiping the KHO magic, so restoring the range fails.

Let's return the error instead. The walk then stops, and
kho_mem_retrieve() logs the failure and drops the handover. The boot
carries on without it. Ranges that the walk had already reserved stay
reserved, since freeing them would need the same array growth that
just failed. The rest of the preserved memory is released like any
other free memory.

reserve_mem= revives its regions from the handover before
mm_core_init(), and relies on the walk to reserve them. They have to
stay reserved when the handover is dropped, so make
reserve_mem_kho_revive() reserve its region itself.

Fixes: fc33e4b44b27 ("kexec: enable KHO support for memory preservation")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 18 +++++++++++++++---
 mm/memblock.c                |  8 ++++++++
 2 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 43ecef317cfd..a0429e85132b 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -623,6 +623,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	unsigned int order;
 	phys_addr_t phys;
 	u64 sz;
+	int err;
 
 	phys = kho_decode_radix_key(key, &order);
 
@@ -630,8 +631,14 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	page = kho_get_preserved_page(phys, order);
 
 	/* Reserve the memory preserved in KHO in memblock */
-	memblock_reserve(phys, sz);
-	memblock_reserved_mark_noinit(phys, sz);
+	err = memblock_reserve(phys, sz);
+	if (err)
+		return err;
+
+	err = memblock_reserved_mark_noinit(phys, sz);
+	if (err)
+		return err;
+
 	info.magic = KHO_PAGE_MAGIC;
 	info.order = order;
 	page->private = info.page_private;
@@ -1731,13 +1738,18 @@ static void __init kho_mem_retrieve(void)
 	const struct kho_radix_walk_cb cb = {
 		.leaf = kho_preserved_memory_reserve,
 	};
+	int err;
 
-	if (kho_radix_walk_tree(&kho_in.radix_tree, &cb, NULL))
+	err = kho_radix_walk_tree(&kho_in.radix_tree, &cb, NULL);
+	if (err)
 		goto err;
 
 	return;
 
 err:
+	pr_warn("failed to reserve preserved memory: %pe, disabling KHO revival\n",
+		ERR_PTR(err));
+
 	/*
 	 * Failed to initialize preserved memory. Clear FDT and radix so KHO
 	 * users don't treat it as a KHO boot.
diff --git a/mm/memblock.c b/mm/memblock.c
index a450092a80fb..7b29b657a348 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -2746,6 +2746,14 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 		return false;
 	}
 
+	/* KHO reserves preserved memory, but not if it drops the handover. */
+	err = memblock_reserve(*p_start, size);
+	if (err) {
+		pr_warn("KHO reserve-mem '%s' could not be reserved: %d\n",
+			name, err);
+		return false;
+	}
+
 	reserved_mem_add(*p_start, size, name);
 	pr_info("Revived memory reservation '%s' from KHO\n", name);
 
-- 
2.56.1


