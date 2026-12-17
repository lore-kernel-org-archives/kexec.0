Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D275606A32D
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 09:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ijZosRBe;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eplC3C2s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=npDgGfoCRD7v1jThRA30oAr9yoMae2uSmiJsJiMgfhw=; b=ijZosRBetIV2UxvL8UlR2ONKcw
	jyoU4+35sy18jTKLDmLIJsCprb5RZJAVdTdyHhoQomPaRTf47XeLO+kqDNDYhF4gXZia6iwSQLoWC
	hDNbO+zODHQZZdrJx2k2LT96nUEEZKhcAaS/IwAweRvnrZohLUejXsGW0uRtZYxKrdJfpEwkGjOKW
	7y69jb5uq7jhH+r0y85ErNBGVuDAKce1PscTXrMB0KRm+hjOn/Dkc6gA5Xi6ePUFCPWZviFTM7m7x
	8AO6WAVFbUMZMfdEwrcZs5SIuWov0OADuf9ErAdWh+0rDli5hee2BPCUYFr3u5DU7EOHJoZDYz4d+
	2XkASI8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7aE-0000000GB7h-1Oz0;
	Thu, 17 Dec 2026 09:15:30 +0000
Received: from out199-18.us.a.mail.aliyun.com ([47.90.199.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7aA-0000000GB5y-1Eyc
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 09:15:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797498795; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=npDgGfoCRD7v1jThRA30oAr9yoMae2uSmiJsJiMgfhw=;
	b=eplC3C2sZjE1A0epRDsAJ1nbBSHvVNb01AXbb8Gtsx76DI1yWQINoCRMl6hwunwkV8dUR3K2Ff/u8vEGpyO9x1jCW/aFzMdShnOEIdVsh3LQQsVC7ZuorObcYOHwNfPMxHbiRWe1F+HE23e4a2DHiXS3M0iF8+lWUgznSftad3o=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R691e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=fengwei_yin@linux.alibaba.com;NM=1;PH=DS;RN=87;SR=0;TI=SMTPD_---0XHbE8LX_1797498788;
Received: from U-V2QX163P-2032.local(mailfrom:fengwei_yin@linux.alibaba.com fp:SMTPD_---0XHbE8LX_1797498788 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 17:13:11 +0800
Date: Thu, 17 Dec 2026 17:13:07 +0800
From: YinFengwei <fengwei_yin@linux.alibaba.com>
To: Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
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
	Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
	Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
	Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
	Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
	Matthew Brost <matthew.brost@intel.com>,
	Nico Pache <nico.pache@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
	Rakie Kim <rakie.kim@sk.com>, Rik van Riel <riel@surriel.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Usama Arif <usama.arif@linux.dev>,
	Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
	linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
	linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-mips@vger.kernel.org,
	linux-sh@vger.kernel.org, linux-doc@vger.kernel.org,
	Phillip Lougher <phillip@squashfs.org.uk>,
	Pratyush Yadav <pratyush@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Dan Williams <djbw@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Yoshinori Sato <ysato@users.sourceforge.jp>,
	Rich Felker <dalias@libc.org>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
Message-ID: <ayOno1uFQGmStsxV@U-V2QX163P-2032.local>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_011526_602285_F9EF9FC7 
X-CRM114-Status: UNSURE (   6.44  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_IN_DEF_DKIM_WL autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wed, Dec 16, 2026 at 03:02:51PM -0500, Zi Yan wrote:
> This series uses the PG_folio page flag (reserved by commit b26c65bedbff4
> "mm/page-flags: remove PG_private") to identify pages belonging to
> non-hugetlb rmappable folios, and stops calling into rmap for user-mapped
> non-folio pages (e.g., driver buffers mapped via vm_insert*(),
> remap_vmalloc_range*(), or driver ->fault(), and vDSO).

For pages inserted via vm_insert_page(), memory_failure() can locate the mapping
task through rmap. Why are these pages being filtered out here? Thanks.

Regards
Yin, Fengwei


