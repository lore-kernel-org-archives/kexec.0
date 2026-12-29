Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DC1606A687
	for <kexec@archiver.kernel.org>; Tue, 29 Dec 2026 18:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PVqW+O6y;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DQkHh7cG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NxGQjpAP49qnGQjVonsK01+XfDdIU3H11+ezGNr54Ns=; b=PVqW+O6yEB0Tfc
	bxuDIwOZ1X2CSoI7xG6CmwiEC0ZiHyOKecO3XersaMXvDdB4Q+eP/kvJoZqvzuyA2K4G7X5aK3KT6
	ukUgle/jBYargK6O/QgX9H7L/UQ3UnTUaIb+6+b+qPf57qNdubRDSz3nBL0jJ90527hl2JiSn3xT3
	G69/YYMCpq+omtctZwoDM/nJlcU5QQ9/ciWC8P0hhO0vSUMkliMzbH2Tb0URWIErOOxd20XUVsKfK
	/U9tkJLC/woPaySbODYpG25Ykh3+B85ojrafdLvDA2Lm3zJJ6SpTuH4QyXViuvLmMB0Kvpd+T12Fc
	01K7uX6bo3MkT3c9/vDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xic3D-00000004QkC-0AQF;
	Tue, 29 Dec 2026 18:35:59 +0000
Received: from out-206.mta0.migadu.com ([2001:41d0:1004:224b::ce])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xic3A-00000004QjZ-1zXW
	for kexec@lists.infradead.org;
	Tue, 29 Dec 2026 18:35:58 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=cMC2fPpSou3cyK4iCNhiNzr9gvZRffBr/Yj5ssAqwyg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798569353; v=1; x=1799174153;
 b=DQkHh7cGNa8f4L2rqocXymX081Zm+H8alAqPLM6ZcslFLJFNSFLqJ3LvV+LhpD79Txjo+HdB
 nFLhIYJXWy5eAw16CD3go/sp9eoLZkKXifgmKW7A1PIMrQM4y5ZamzaDUW+6mXsI1pky2MQV1uq
 +MBJe+XSSuBrEGXzHdmCliSQ=
X-Envelope-To: kexec@lists.infradead.org
Received: by mta10.migadu.com with ESMTPS id 626fb8cbd591fee9;
	Tue, 29 Dec 2026 18:35:53 +0000
X-Mizu-Trace-ID: 626fb8cbd591fee9
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Zi Yan <ziy@nvidia.com>
Cc: Usama Arif <usama.arif@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Hugh Dickins <hughd@google.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Barry Song <baohua@kernel.org>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Byungchul Park <byungchul@sk.com>,
	Dev Jain <dev.jain@arm.com>,
	Gregory Price <gourry@gourry.net>,
	Harry Yoo <harry@kernel.org>,
	Jann Horn <jannh@google.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Matthew Brost <matthew.brost@intel.com>,
	Nico Pache <nico.pache@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	Rakie Kim <rakie.kim@sk.com>,
	Rik van Riel <riel@surriel.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-btrfs@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	amd-gfx@lists.freedesktop.org,
	linux-cxl@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	nvdimm@lists.linux.dev,
	linux-mips@vger.kernel.org,
	linux-sh@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH for 7.6 23/26] docs/mm: document procfs and pagemap behavior for non-rmappable pages
Date: Tue, 29 Dec 2026 10:35:45 -0800
Message-ID: <20261229183546.2500940-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261216-add_pg_folio-v1-23-ee31b3b253a3@nvidia.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_103556_658267_793314B4 
X-CRM114-Status: GOOD (  31.16  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 15:03:14 -0500 Zi Yan <ziy@nvidia.com> wrote:

> Pages that are not tracked by reverse mapping (PG_folio clear, e.g., vDSO
> or driver-allocated pages mapped into userspace) no longer maintain a
> mapcount or contribute to NR_FILE_MAPPED.
> 
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: David Hildenbrand <david@kernel.org>
> To: Jonathan Corbet <corbet@lwn.net>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Mike Rapoport <rppt@kernel.org>
> Cc: Suren Baghdasaryan <surenb@google.com>
> Cc: Michal Hocko <mhocko@suse.com>
> Cc: Shuah Khan <skhan@linuxfoundation.org>
> Cc: Randy Dunlap <rdunlap@infradead.org>
> Cc: linux-mm@kvack.org
> Cc: linux-doc@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-fsdevel@vger.kernel.org
> ---
>  Documentation/admin-guide/mm/pagemap.rst | 12 +++++++++---
>  Documentation/filesystems/proc.rst       | 13 +++++++++++--
>  2 files changed, 20 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/admin-guide/mm/pagemap.rst b/Documentation/admin-guide/mm/pagemap.rst
> index f000296e5ab37..b48960de5d272 100644
> --- a/Documentation/admin-guide/mm/pagemap.rst
> +++ b/Documentation/admin-guide/mm/pagemap.rst
> @@ -50,7 +50,9 @@ There are four components to pagemap:
>     process. Bit 56 is clear when any page page of the larger allocation
>     is *maybe* mapped in a different process. In some cases, a large allocation
>     might be treated as "maybe mapped by multiple processes" even though this
> -   is no longer the case.
> +   is no longer the case. For pages that are not tracked by reverse mapping
> +   (e.g., vDSO or certain driver-allocated pages mapped into userspace), bit 56
> +   is always clear.
>  
>     Efficient users of this interface will use ``/proc/pid/maps`` to
>     determine which areas of memory are actually mapped and llseek to
> @@ -62,7 +64,9 @@ There are four components to pagemap:
>     (e.g., THP) is mapped. In these configurations, the average number of
>     mappings per page in this larger allocation is returned instead. However,
>     if any page of the large allocation is mapped, the returned value will
> -   be at least 1.
> +   be at least 1. Pages that are not tracked by reverse mapping (e.g., vDSO or
> +   certain driver-allocated pages mapped into userspace) report 0 even when
> +   mapped.
>  
>  The page-types tool in the tools/mm directory can be used to query the
>  number of times a page is mapped.
> @@ -183,7 +187,9 @@ LRU related page flags
>  9 - RECLAIM
>     The page will be reclaimed soon after its pageout IO completed.
>  11 - MMAP
> -   A memory mapped page.
> +   A memory mapped page. Not set for pages that are not tracked by reverse
> +   mapping (e.g., vDSO or certain driver-allocated pages mapped into
> +   userspace).
>  12 - ANON
>     A memory mapped page that is not part of a file.
>  13 - SWAPCACHE
> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
> index 8696359b06498..5c7c4c3337fd0 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -525,6 +525,11 @@ average number of mappings per page in this larger allocation might be used
>  as an approximation for the number of mappings of a page. The PSS calculation
>  will be imprecise in this case.
>  
> +Pages that are not tracked by reverse mapping (e.g., vDSO or certain
> +driver-allocated pages mapped into userspace) do not maintain a mapcount.
> +Such pages are accounted as "private" and contribute their full size to PSS
> +even when mapped multiple times.
> +

This makes the vDSO show up as Private_Clean in every process, so it looks
like memory that only that process uses. Could we account these pages as
shared instead, like smaps_account() already does for non-present entries
("maybe shared, but not sure how often")? That would also match pagemap,
which never reports them as exclusively mapped.

>  "Referenced" indicates the amount of memory currently marked as referenced or
>  accessed.
>  
> @@ -722,7 +727,9 @@ size, in KB, that is backing the mapping up.
>  Note that some kernel configurations do not track the precise number of times
>  a page part of a larger allocation (e.g., THP) is mapped. In these
>  configurations, "mapmax" might correspond to the average number of mappings
> -per page in such a larger allocation instead.
> +per page in such a larger allocation instead. Pages that are not tracked by
> +reverse mapping (e.g., vDSO or certain driver-allocated pages mapped into
> +userspace) do not maintain a mapcount and are not reflected in "mapmax".
>  
>  1.2 Kernel data
>  ---------------
> @@ -1191,7 +1198,9 @@ Mapped
>                files which have been mmapped, such as libraries. Note that some
>                kernel configurations might consider all pages part of a larger
>                allocation (e.g., THP) as "mapped", as soon as a single page is
> -              mapped.
> +              mapped. Pages that are not tracked by reverse mapping (e.g.,
> +              vDSO or certain driver-allocated pages mapped into userspace)
> +              are not included.

Does Mlocked need the same note? mlock_pte_range() now skips these pages,
so an mlocked KVM vCPU mapping, for example, still counts in VmLck but no
longer in Mlocked.

>  Shmem
>                Total memory used by shared memory (shmem) and tmpfs
>  KReclaimable
> 
> -- 
> 2.53.0
> 
> 

