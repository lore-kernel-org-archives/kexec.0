Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06482606A336
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 10:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ieDVjTz2;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a1b7NTTH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bbBUWyzBME80CqICLHE+NSUtqOb//rkseijNf0ho5VI=; b=ieDVjTz2bgrpB9
	9NfBsLFe72vszCbaxEh+d3BX2OV4Wf6MFovh9dKOsgXjPoUi35hwR3iU0jR9Iz330P9Txkt7jliyB
	PwPtB0n9awDuCJBSs5PYaqr8y6P/JZJF133cWLMcpRxtt5LxpAzPrhhVBsmKp0UovQWdnYHxeKC/l
	9KlhoMqrKJzGLBF6/067KjG1ZCqrPafH1cqMnVRlD/J1uNYs57mAPNIytMdt7xPpS8QKDEZQAG5Ww
	PRM0YrGDHJY3HLRlLwpvcpyMu6sjlDnKicXRJaCqQVnfy2Srgfzc198ApZIfo0tr4LGjieKdz+UKm
	thxcJkyYeUc+F0j8VCXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPoP-0000000A9w4-2jbA;
	Tue, 15 Dec 2026 10:31:13 +0000
Received: from out-95.mta1.migadu.com ([2001:41d0:203:375::5f] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPoJ-0000000A9vG-2zbV
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 10:31:11 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=/IDlpU36lyJT95bX+RgLqcebJW+dRX0oMu+R6gpXmhQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330665; v=1; x=1797935465;
 b=a1b7NTTHkXvMdgUB8eqtTZAVgKO7Ly6D0zExsZ+p9yzV24XZFOL4DBRnxBsWEKH7oZQT5cKl
 DDSlBjmTUxNNIyleHQgv7nJZHvzZt/0jn6+z++QXId2zmPdI6OaozbDwBuZqmNRX234k8f42pwZ
 LVs/mhAAOO22xMDPyAmp2oB4=
X-Envelope-To: kexec@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 45e68bae0576a9c0;
	Tue, 15 Dec 2026 10:30:38 +0000
X-Mizu-Trace-ID: 45e68bae0576a9c0
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Tue, 15 Dec 2026 18:29:39 +0800
Subject: [PATCH 3/3] mm/hugetlb_cgroup: fall back to root when the mm has
 no owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-for-memfd-cgroup-v1-3-124d43ed4e63@kylinos.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797330584; l=1977;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=gPRe4z7KAudLuvh51LycXjlNsi7gOuuJ/gWFo2tEZ54=;
 b=IBYo14jhzIH+LjuWmRoqRDEKoPZTDIEMvUygNKn/f/zNtYs6hJFtFOg0xaSdABEt4M747/Cmg
 qbROWmtC0lxDdEkFDKS+Kz4Md21/PlxPKpnqYdeTUjuAorve7YiFTdh
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_023107_910334_ADDCACD3 
X-CRM114-Status: GOOD (  11.90  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfu Li <lihongfu@kylinos.cn>

When the mm has no owner, hugetlb_cgroup_from_mm() returns NULL and
__hugetlb_cgroup_charge_cgroup() fails with -ENOMEM.
mm_update_next_owner() clears mm->owner when the owner exits or execs
and no other task can take over the mm. The mm_struct can still outlive
its owner because other references keep it alive: iommufd records the mm
that set up an IOMMU_IOAS_MAP_FILE mapping in iopt_pages->source_mm,
held with mmgrab(), and passes it to the allocation when a kernel thread
populates the mapping. The mapping can outlive the process that created
it, for example when that process exits after the iommufd and mdev fds
were inherited or passed to another process, or when it execs with those
fds still open, leaving source_mm without an owner.

For such a mapping, the charge would fail with -ENOMEM even though the
mapping can still be used. Fall back to root_h_cgroup for the hugetlb
cgroup charge, and drop the now unreachable NULL check in
__hugetlb_cgroup_charge_cgroup().

Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 mm/hugetlb_cgroup.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
index 67446ad41757..51a62f4c4f09 100644
--- a/mm/hugetlb_cgroup.c
+++ b/mm/hugetlb_cgroup.c
@@ -292,7 +292,7 @@ static struct hugetlb_cgroup *hugetlb_cgroup_from_mm(struct mm_struct *mm)
 	if (mm)
 		task = rcu_dereference(mm->owner);
 #endif
-	return task ? hugetlb_cgroup_from_task(task) : NULL;
+	return task ? hugetlb_cgroup_from_task(task) : root_h_cgroup;
 }
 
 static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
@@ -307,11 +307,6 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
 again:
 	rcu_read_lock();
 	h_cg = hugetlb_cgroup_from_mm(mm);
-	if (!h_cg) {
-		rcu_read_unlock();
-		ret = -ENOMEM;
-		goto done;
-	}
 	if (!css_tryget(&h_cg->css)) {
 		rcu_read_unlock();
 		goto again;

-- 
2.54.0


