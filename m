Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FDC606A333
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 04:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uqy9vbWB;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Esn6xaGh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oLZywBlN/4GMPqYIMkJRA3dlzzAvNiuLA9UMLYpIH2g=; b=uqy9vbWB+ren72lPCFAcEvO4d6
	7PtCTSawzVf312LlwfJf1QD7cE1B96fWvpM5GCNVq3gnUS0VQWCMcgolW0aNRjO6Yo4tg//6wobsZ
	8dcfOhYFcuywrPDui/w7hfeaywgvNf4gYUwF4MNRauXKx+VrVA1kqR4r1tI6/RRwDZMkBT2xvCtSN
	3VJs4Tj+RUmpQ0LYcDrI5eCIJKzEOwllp4aj7dtYlafHQ6x/N5sS3W+UeGgAuHDPTRdCgGyzPq3ZJ
	/SSjq63bwj84dSzevxKGubjYr8XgTpws3HoWJMBqF9x9sece2Afnwjcz/72LKdh9fXwKrGWcp7cNi
	2w0HiWYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3en-00000003DFD-2EG1;
	Sun, 06 Dec 2026 04:15:25 +0000
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3eg-00000003DBO-42pF
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 04:15:20 +0000
Received: by mail-yx1-xb129.google.com with SMTP id 956f58d0204a3-67c246c0c60so2539041d50.0
        for <kexec@lists.infradead.org>; Sat, 05 Dec 2026 20:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796530517; x=1797135317; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oLZywBlN/4GMPqYIMkJRA3dlzzAvNiuLA9UMLYpIH2g=;
        b=Esn6xaGh7k8LDMA79NHAUJBbU0QDJpUFCPxFKjrT/dlUM/KJfD7eRKXM2YVrFfFSPn
         mW3K4DFVNc9s7ya9Eppg7u8Bg73T0EVH8mws7nTQgo5Q2D7oToCUzSEX6WPcHYUK/6XY
         ++hJvUBD1wGXkppBWs6TEqOxnhYcKR8OmgUNk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530517; x=1797135317;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oLZywBlN/4GMPqYIMkJRA3dlzzAvNiuLA9UMLYpIH2g=;
        b=j5WTwIs75nRmRSFXFwHA212sh4L6YdffDMHERxYXV2XFX2KKd9vr6r666AYhaKxw0o
         eh3d8R3YUv4ENtbtmh9kwrvH+wXkdoQGU96ycYVONBroLvPh6bNhHS4x5FQ0a7guZ3/w
         cwGpiGMjLvjnWT3Ru13lHzmiq6l3LNdX05zz6YCECtxmXGKXOdORdtmNlXYZ+akunJh1
         0f+qgBifWKILvvVmdhJs6/9PlLcIghBs26QDRfBo9gtcRZe8TtZcXfmvLkrX1HLNtBcS
         yqlzJb+FsYxPy1Xyym4nh/rZWRC31xl0UhPwwuA404lYxvF1dsjLA4zBf9EAhnO+C823
         5wwg==
X-Forwarded-Encrypted: i=1; AL+hErEOVD33FPvVIlLFhKlvVvpCkabiye+lHnbmVYzx0groE64gMHbgxHyShv6eGJA0Po9ylslmkA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHEU/065jZp/zoOGitRxbX7P+pu7RDDHL9ObQ/pKwdNyLw7VRtm
	JVZzFyNFjShRIlsZgHVKAHKM2qfacDbhhJSEX3IVwE2DAmiFW+OrwTcZyRLoKbXgFF4=
X-Gm-Gg: AZFdTZeBpVB9Vn5I2zRgF/21G4KIBp6eMuB/MOHDRAP4VEfC2cxMxXi6h4jA/TBsvxV
	aMOhmgHs0JJwqB27R+u6BoKz7zVwPpMi8toZHHbQJ2+VsSXjNzqIKdP8WzCPsyDY8yp/Enuv2aE
	qJKC+/yK7+twYvv66eDgZQIsxOVB/o/ueSMKWs4j99QAxZjhJsNJeWZwZRwDUUANW08G5mYAkCS
	eTEdv+Hg8MgxBivjE609qK2fV+ZxxW6HuR4pLRL+Xvj3rhbkrXzsAmC7x9sJ9x9phaxvy9LLDAb
	P7bX4twKiNTXEeWpFJCQFV6dXpIfs6UzXnU+cy8xtb1Y8EBeWIkdXUVSL/AOv7q8pKlQz4FZ+gQ
	hk7Li9bfEuNNMawQvJCK0e2h5A4Y0jFlyeqIfmFH81qlaSOPdz+t/fs/MOfMpSUVEoVplfrmJlH
	LWv7/nCAf/4QESxxCpAvHnqe/XMhphiL1SGqhoxhvtr1stkLe6N+xieA27mhgfSJsUPel/e7Yhy
	aPJ3Xmu85vOsLKlvH2/Hwg15qAFZHqs1rBhVKCHfgdenAvP+vnoqyLRxBVExszQ4Xy++HSR7Tgp
	kkCfF4XAOJ7+2glUxR/zyyZSAQyeMW6SylYaxrFAD0ry+PATC3zXc0Qxc7Uq3TUZGOskb+Pm1M3
	PXIxJWkV+t6KkNkR/MedVrRsWUDVCxFW65dZ0XljDns3ZQeQKNj7YvPOMS1pKHSz8gA1FlJNoX0
	lAdkc2FSSpzrzq5uYB/EhljK9VG/wMQ6bgZ3j2m9jJa6J/nmYRZ19pqo4HP3q41g+0e/db0hLqH
	u1JWeBPf7x79rvdFamvTl4=
X-Received: by 2002:a05:690e:138a:b0:67b:f56b:4a4f with SMTP id 956f58d0204a3-67f6ec43c2fmr3046136d50.26.1796530517566;
        Sat, 05 Dec 2026 20:15:17 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08479asm3073485d50.8.2026.12.05.20.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:15:16 -0800 (PST)
Date: Sat, 05 Dec 2026 20:15:13 -0800
Message-ID: <f04330ee4f635c5de6eadff66ad88fd8c1018141.1796530230.git.chris@chrisdown.name>
In-Reply-To: <cover.1796530230.git.chris@chrisdown.name>
References: <cover.1796530230.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 3/3] kho: drop the handover if preserved memory can't be
 reserved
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
X-CRM114-CacheID: sfid-20261205_201519_029172_62493B02 
X-CRM114-Status: GOOD (  23.82  )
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

kho_preserved_memory_reserve() reserves each range of preserved memory
in memblock and marks it noinit, but ignores both return values. Either
can fail when memblock has to grow its reserved array and can't find
room for the new one. At this point in boot, memblock only allocates
from the bootmem areas and from blocks with no preserved memory in
them, so for that to happen the bootmem has to be close to full and the
preserved memory badly fragmented and spread over most of memory. It's
unlikely, but possible. When it happens, the boot goes on as if the
range were reserved, and two things can follow:

- If the reservation failed, memblock_free_all() hands the range to the
  page allocator with the previous kernel's data still in it, while its
  KHO user still expects to restore it. A memfd preserved through LUO
  can then get back pages that belong to someone else. Oh dear!
- If only the noinit marking failed, the struct pages can be
  initialised later, wiping the KHO magic, so restoring the range fails.

You might wonder, doesn't this not matter because the boot would fail
anyway? But, in fact, it can go on, because the memory map is already
allocated and nothing else needs memory from memblock between the walk
and memblock_free_all(). For example, if one preserves a memfd with
140000 pages interleaved with another file and then uses reserve_mem=
to fill most of the next kernel's bootmem, one gets this message for
each range that the kernel can't reserve:

    memblock: Failed to double reserved array from 131072 to 262144 entries !

That kernel then boots to userspace as usual, where retrieving the
memfd fails with -EIO:

    WARNING: kernel/liveupdate/kho_core.c:531 at kho_restore_page+0x157/0x170
    memfd_luo: Unable to restore folio at physical address: 7fe62000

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

Dropping the handover is only safe with the previous two patches
applied. Without them, kho_init() would release the inherited bootmem
areas as CMA while the kernel is still running out of them, or free
them in its error path.

With this applied, the same boot logs the failure once and comes up
without the handover:

    memblock: Failed to double reserved array from 131072 to 262144 entries !
    KHO: failed to reserve preserved memory: -ENOMEM, disabling KHO revival

Fixes: fc33e4b44b27 ("kexec: enable KHO support for memory preservation")
Reviewed-by: Pratyush Yadav <pratyush@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 18 +++++++++++++++---
 mm/memblock.c                | 11 +++++++++++
 2 files changed, 26 insertions(+), 3 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 959413599073..055e0fa3e604 100644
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
index a450092a80fb..3e356299167c 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -2746,6 +2746,17 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 		return false;
 	}
 
+	/*
+	 * KHO reserves the preserved memory, but that happens later. Handover
+	 * failures can leave it unreserved.
+	 */
+	err = memblock_reserve(*p_start, size);
+	if (err) {
+		pr_warn("KHO reserve-mem '%s' could not be reserved: %pe\n",
+			name, ERR_PTR(err));
+		return false;
+	}
+
 	reserved_mem_add(*p_start, size, name);
 	pr_info("Revived memory reservation '%s' from KHO\n", name);
 
-- 
2.56.1


