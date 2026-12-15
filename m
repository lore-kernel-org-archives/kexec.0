Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4889A606A32E
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 10:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q7qIg4LN;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rrMn0KQ0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AM5PlVkKsFcFQnsVhu0z9IHvYI8ckyCEBm1x6Szhkd8=; b=q7qIg4LNzhNzAm
	vOfodm9uhAc9Vu7w/De50Q8kDe0v0Z92xvsTa3pSXkSsfisPq+6N3d+gVWgSEqKtRFTgLjQzGQCrY
	0N2nvomDe10AgUwJENGuV9nVgeBs082c9Op9AyfVmH5PhAJsKUB13W2p/hTYZ+PC+L/SZW3SmUl7u
	ZC/HGmJimmd76ublvBCpFFvoRptqTkxmEvRTwWcKcsQBsUI3mXtc0WPh3039z8RbJKqYESnYaFI+Q
	oJ67oHSQ/56CokW2SiaNrh6VgnB+B+b1GE3czwYoT99XD05f/c4xb+EulX0g2yHmCAYWsvWyue/JY
	t6Lqr+0bXPK0zGaao8fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPnl-0000000A9oC-01Dq;
	Tue, 15 Dec 2026 10:30:33 +0000
Received: from out-152.mta0.migadu.com ([2001:41d0:1004:224b::98] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPng-0000000A9mm-3csw
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 10:30:30 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=7a5qtq/t5fT9Okx+5DvnMyjjcX1ztOA+Zni/ZjSWVzg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330626; v=1; x=1797935426;
 b=rrMn0KQ09okV0H0u1TP/rjukluZIVkbWCDoPWneaToSzRUtLypdXJdb9q3/d7j0aGwZAU6m8
 AmF+RJAL/dqgFGzLq9AbrynpFWxueY6RLzpvYJh8Ucs8MqCaoojYzbSOi448hnRHCh14RW0N6d4
 oAH7GVeZZlS5k2DF/wzj4Ukw=
X-Envelope-To: kexec@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 085cfa0aa7be9232;
	Tue, 15 Dec 2026 10:30:20 +0000
X-Mizu-Trace-ID: 085cfa0aa7be9232
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Tue, 15 Dec 2026 18:29:38 +0800
Subject: [PATCH 2/3] mm/memfd: charge shmem memfd folios to the mapping
 owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-for-memfd-cgroup-v1-2-124d43ed4e63@kylinos.cn>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
In-Reply-To: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
To: Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, 
 Dave Airlie <airlied@redhat.com>
Cc: hongfu.li@linux.dev, dri-devel@lists.freedesktop.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797330584; l=2049;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=giifb1TriHn5EI2s/tVS3MopBAp4CQalA/HkgipsoaU=;
 b=MT5KzHwpaVvbA2mE1IseTFw7EQOj3fAplAvj1jcyOyvrXv1AszvLNqPvF3U2b37WkwleKgG4u
 sdPXGJCeEMxBKBD9EZ87AUexSNrH6bggSS/1lmwwoIModm2ro9+z81e
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_023029_069760_00DD41FC 
X-CRM114-Status: GOOD (  12.54  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfu Li <lihongfu@kylinos.cn>

When a shmem-backed memfd is mapped with IOMMU_IOAS_MAP_FILE and
populated on first access, memfd_alloc_folio() calls shmem_read_folio().
That path has no vma and no faulting task, so shmem_get_folio_gfp()
derives fault_mm as NULL and the newly allocated folio is charged with
mem_cgroup_charge(folio, NULL, gfp), which falls back to current->mm.
For a kernel thread, current->mm is NULL, so the charge lands in
root_mem_cgroup and the owner's memory.max is bypassed.

memfd_alloc_folio() already receives the mm that owns the mapping from
memfd_pin_folios(). Derive its memcg and run shmem_read_folio() inside a
set_active_memcg() scope, so the charge no longer depends on current->mm.

Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 mm/memfd.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/mm/memfd.c b/mm/memfd.c
index 5247001cd301..a151699cbdc5 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -18,6 +18,8 @@
 #include <linux/shmem_fs.h>
 #include <linux/memfd.h>
 #include <linux/pid_namespace.h>
+#include <linux/memcontrol.h>
+#include <linux/sched/mm.h>
 #include <uapi/linux/memfd.h>
 #include "internal.h"
 #include "swap.h"
@@ -75,8 +77,9 @@ static void memfd_tag_pins(struct xa_state *xas)
 struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx,
 				struct mm_struct *mm)
 {
-#ifdef CONFIG_HUGETLB_PAGE
+	struct mem_cgroup *memcg, *old_memcg;
 	struct folio *folio;
+#ifdef CONFIG_HUGETLB_PAGE
 	gfp_t gfp_mask;
 
 	if (is_file_hugepages(memfd)) {
@@ -170,7 +173,13 @@ struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx,
 		return ERR_PTR(err);
 	}
 #endif
-	return shmem_read_folio(memfd->f_mapping, idx);
+
+	memcg = get_mem_cgroup_from_mm(mm);
+	old_memcg = set_active_memcg(memcg);
+	folio = shmem_read_folio(memfd->f_mapping, idx);
+	set_active_memcg(old_memcg);
+	mem_cgroup_put(memcg);
+	return folio;
 }
 
 /*

-- 
2.54.0


