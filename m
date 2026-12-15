Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CB1606A322
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 10:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dYIeYQn2;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cPwIJn7H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=x2M5so6ARk+cLejZdceMfIS6WiElUHKwKKBO+5EFZaQ=; b=dYIeYQn2sycxLr4G0cxF35g2Ll
	NsiDgcIxp6j7ETNVd2iE33QHajKrsd4j5RdJXp8Aoauyxi/BeHLOrWkISRmX821mXkz6aMbXqJ/D+
	lMTBuTj2xI8uRqz3dkhsaoKKhWusHS4CqYFmxrfuPV49Hjdw1GQKS0UIXV4v+QTNTeHh/cUZKaeN8
	VBpc7TvfeC9s8eV3Df5dT957xbUv3u+TAZ9hkYHHJpRxPEe06p2c8gmAafoAcn8/igi4ZozN+cBuJ
	1DWMaqUhcIDahJ5MAtDlk5Xlp+bWWXjmJ6I2BIja/c1Q/9WhdZnDQvKZ7MPfwjeLNouYzA0rbkAnf
	pf7QAQcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPnF-0000000A9eF-19eY;
	Tue, 15 Dec 2026 10:30:01 +0000
Received: from out-9.mta1.migadu.com ([2001:41d0:203:375::9] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPnB-0000000A9dM-1NC2
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 10:29:59 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=svldUaFL1/ZAuZXbgz99vfdemgOYBfKBFGFjOpDBJpc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330594; v=1; x=1797935394;
 b=cPwIJn7HUSXEHui4gMAcZvZAbzJhDeEw3jqO4kxwezIztxlQIicqtJ8kLxiu/UKInivL/xua
 Ixj99CQ0AQKKUWgZF+cXfShPc0SWEmrPiUTZGn3mavTOmXB4EQU1ZQu0+xTxGB8NBslrtb0m4/W
 v/VI++5c/1S5ZLWCutSVWJn4=
X-Envelope-To: kexec@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 699eea163bfa01d6;
	Tue, 15 Dec 2026 10:29:53 +0000
X-Mizu-Trace-ID: 699eea163bfa01d6
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Subject: [PATCH 0/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
Date: Tue, 15 Dec 2026 18:29:36 +0800
Message-Id: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqEMAxA4atI1gZs5wf1KuLC1NTJgFZSHQTx7
 nZ0+S3e2yGyCkeosx2UfxIlTAkmz8B9umlglD4ZbGHfxhYV0hN9UBx59D26QcM6Y0nEj1dJnSE
 HqZyVvWzXtWlvx5W+7Jb/Co7jBDUaOSJ3AAAA
X-Change-ID: 20261209-b4-for-memfd-cgroup-8bbe358ba1bc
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797330584; l=2415;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=svldUaFL1/ZAuZXbgz99vfdemgOYBfKBFGFjOpDBJpc=;
 b=LvP7K/OubV3Apvxxob84afotU1yIScO4PaDW5FzHV4krCZDHNDdu43HlGy/2xKHqWOo15/7Sa
 nSCWh6nkZA7DDfuLvAMkjBBBPs3NBUvOeS0Bktfe8iVjjBvdzdhszGK
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_022957_612071_2DECADE6 
X-CRM114-Status: UNSURE (   7.25  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
IOAS has no iommu_domain attached. An IOAS that only serves emulated-IOMMU
devices, such as an mdev, has no such domain, so the first access can come
from a kernel thread instead, for example vfio_dma_rw() in the i915 GVT-g
worker.

memfd_alloc_folio() then allocates the missing folios, and the hugetlb
reservation and folio charges resolve their target cgroups from
current->mm. For a kernel thread current->mm is NULL, so the memcg charge
lands in root_mem_cgroup and the hugetlb cgroup charge in the worker's own
hugetlb cgroup (usually root), instead of the mapping owner's cgroups. A
process confined to a hugetlb or memory cgroup can then bypass
hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.

The series makes the folio charges use the mm that owns the mapping:

Patch 1: passes iopt_pages->source_mm down to the hugetlb reservation
and folio charges.

Patch 2: charges shmem-backed memfd folios to the memcg of the mapping
owner's mm, using a set_active_memcg() scope.

Patch 3: falls back to the root hugetlb cgroup when the mm has no owner,
like get_mem_cgroup_from_mm().

The problem was reproduced with a hugetlb memfd that is sized by
ftruncate() but left unpopulated, mapped with IOMMU_IOAS_MAP_FILE into an
IOAS with no iommu_domain. A small test module attached an iommufd access
and called iommufd_access_rw() from a kernel thread.

---
Hongfu Li (3):
      iommufd: charge memfd folios to the mapping owner's cgroups
      mm/memfd: charge shmem memfd folios to the mapping owner
      mm/hugetlb_cgroup: fall back to root when the mm has no owner

 drivers/dma-buf/udmabuf.c     |  3 ++-
 drivers/iommu/iommufd/pages.c |  9 +++++----
 fs/hugetlbfs/inode.c          |  4 ++--
 include/linux/hugetlb.h       |  9 ++++++---
 include/linux/memfd.h         |  9 +++++++--
 include/linux/mm.h            |  4 ++--
 mm/gup.c                      |  7 ++++---
 mm/hugetlb.c                  |  9 +++++----
 mm/hugetlb_cgroup.c           |  7 +------
 mm/memfd.c                    | 22 +++++++++++++++++-----
 mm/memfd_luo.c                |  4 ++--
 11 files changed, 53 insertions(+), 34 deletions(-)
---
base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
change-id: 20261209-b4-for-memfd-cgroup-8bbe358ba1bc

Best regards,
--  
Hongfu Li <lihongfu@kylinos.cn>


