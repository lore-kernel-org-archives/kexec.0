Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9D6606A31A
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 08:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ESOs/WH0;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=H/jB4czQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:Cc:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ig5sEc0g0EhVgdV1d8TcN+igdhHHy8yslyBrhzSztbU=; b=ESOs/WH0OZLrHC
	yJOxY3TzR5ueVJBi3qoI5PgOcuIuCryj0gdv4OOl1+GlkL/4C5v1GYdV/rUDd6kRQA/SJKNQ6hawk
	OiaYmJyYBbr2OJHn+chKBj5dfHOst3R87nQIPZ/rUjrxuoL6X6SUmlF9a1CDDxu9A/C+30L4CW+iZ
	d5Q5pPLHugHe1yobU8UsjYFf2T5F7Hk/EO7hwBMqX2H8b2yWny3BTwuwqpTY91U3hZpN0ukg58rvP
	T0xbXuHxxbiP2p5teNNUHDiV/LCrAE03g+sJAeiv2sgkxc5D96LuAMwB+S+SxgXW0qVBaBEqVceu1
	m2ZMpt7vaiajlK3xCV+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvea-0000000AA2N-2wnD;
	Tue, 22 Dec 2026 08:55:28 +0000
Received: from out-49.mta0.migadu.com ([2001:41d0:1004:224b::31] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfveX-0000000A9zU-0ott
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 08:55:28 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=+k2TeY09NGpuauTd3dDOj6SwHsj9qa6KFw6Qq5B8O6s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797929719; v=1; x=1798534519;
 b=H/jB4czQ+aLRCfblPR7uG/niQJtSDwhr2RgiUSCZpjRVVaM6IuVbqBGcQ2pPbmHRxPlrPsZ7
 ChrA4Lb6ngJQpsEmoJNiaSLFTtZ+GXBJUrGjgRkBdr5KEAsRkiNlVpcvnYW+v2VPkTsyXr09lgZ
 9hs0a22MPYbSQ4T91jDEjzLY=
X-Envelope-To: kexec@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id f40ea4b5b7cb7ed2;
	Tue, 22 Dec 2026 08:55:14 +0000
X-Mizu-Trace-ID: f40ea4b5b7cb7ed2
X-Migadu-Flow: FLOW_OUT
Message-ID: <49c32a27-5bc5-4ec3-af9e-3aaf9eb71f0b@linux.dev>
Date: Tue, 22 Dec 2026 16:55:02 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: hongfu.li@linux.dev, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 "Gregory Price (Meta)" <gourry@gourry.net>, Dave Airlie
 <airlied@redhat.com>, dri-devel@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>,
 Luca Boccassi <luca.boccassi@gmail.com>, jackyli@google.com
Subject: Re: [PATCH 0/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
To: Ackerley Tng <ackerleytng@google.com>, Mike Rapoport <rppt@kernel.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <a970129a-57eb-4771-82d9-5089b0464b9a@kernel.org>
 <9c324260-0022-4d1a-9318-d430e118249d@linux.dev>
 <31673a10-a223-40c4-8800-fa4ffaca0741@kernel.org>
 <ayPy3eSzEWcAfZCw@kernel.org>
 <CAEvNRgF_rv2-bd2fQK7a+UP+fp60tqCOHFP=9E+KvkdKwD4wqQ@mail.gmail.com>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <CAEvNRgF_rv2-bd2fQK7a+UP+fp60tqCOHFP=9E+KvkdKwD4wqQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_005526_689999_42545485 
X-CRM114-Status: GOOD (  38.34  )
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 12/18/26 00:12, Ackerley Tng 写道:
> Mike Rapoport <rppt@kernel.org> writes:
>
>> On Thu, Dec 17, 2026 at 10:33:28AM +0100, David Hildenbrand (Arm) wrote:
>>> On 12/17/26 09:36, Hongfu Li wrote:
>>>> 在 12/17/26 16:05, David Hildenbrand (Arm) 写道:
>>>>> On 12/15/26 11:29, Hongfu Li wrote:
>>>>>> A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
>>>>>> IOAS has no iommu_domain attached. An IOAS that only serves emulated-IOMMU
>>>>>> devices, such as an mdev, has no such domain, so the first access can come
>>>>>> from a kernel thread instead, for example vfio_dma_rw() in the i915 GVT-g
>>>>>> worker.
>>>>>>
>>>>>> memfd_alloc_folio() then allocates the missing folios, and the hugetlb
>>>>>> reservation and folio charges resolve their target cgroups from
>>>>>> current->mm. For a kernel thread current->mm is NULL, so the memcg charge
>>>>>> lands in root_mem_cgroup and the hugetlb cgroup charge in the worker's own
>>>>>> hugetlb cgroup (usually root), instead of the mapping owner's cgroups. A
>>>>>> process confined to a hugetlb or memory cgroup can then bypass
>>>>>> hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.
>>>>>>
>>>>>> The series makes the folio charges use the mm that owns the mapping:
>>>>> Is that only a hugetlb problem or also an ordinary memfd->shmem problem?
>>>> It is also an ordinary shmem memfd problem. Patch 1 handles the hugetlb
>>>> case, and patch 2 handles the shmem memfd case.
>>> Ah, I missed that piece, thanks.
>>>
>>>>> Charging to the owner is just like what we do during ordinary GUP, right?
>>>> Yes, charging to the owner is what ordinary GUP/faults do: when a
>>>> fault or GUP faults in a page for an mm, the charge is resolved from that
>>>> mm (vma->vm_mm / mm->owner), not from the task that triggers it.
>>>>
>>>> The memfd folios are populated without going through a VMA fault, so the
>>>> series uses the mapping owner's mm recorded in iopt_pages->source_mm:
>>>> patch 1 passes it down for the hugetlb charge, and patch 2 sets the active
>>>> memcg to the memcg of its owner for the shmem charge.
>>> Ok, so the general idea of not charging the caller makes sense to me.
>>>
>>> ... but passing in an MM to memfd_pin_folios for charging purposes? That looks a
>>> bit odd to me. Why not pass in a memcg?
>>>
>>> But I also wonder: shouldn't we have a different mechanism to set/remember who
>>> the memcg of a memfd is?
>> It gets even more interested if memfd is sent with SCM_RIGHTS. The memcg
>> charge remains behind which is an issue for systemd's fdstore AFAIU.
>> Adding Luca as well.
>>
> +1 Google does have this issue too, in the context of guest_memfd (or
> guest memory in general).
>
>>> I have the faint recollection that this was raised before by Ackerley regarding
>>> guest_memfd. Let me CC him if he remembers what I have in mind.
>>>
> Yes, thanks for reaching out! Jacky and I raised a subset of this
> issue.
>
> == How we had this issue with guest_memfd
>
> * guest_memfd is used for guest (VM) memory
> * We want allocations to be charged to the guest's memcg instead of the
>    VMM's memcg
> * We initially did the allocations in thread configured with the guest
>    memcg, only to find that it still gets charged to the thread group
>    leader's memcg (in our case the VMM's memcg)
> * Why: all threads share the same mm, filemap_get_folio() charges
>    current->mm's memcg, which is the VMM's memcg
>
> == Why I think this issue exists
>
> I agree with David, I think memfd_pin_folios()'s oddness begins with
> mem_cgroup_charge(), which accepts mm instead of the memcg directly.
>
> This nudges callers to make allocations in the entire thread group to go
> to the thread leader's memcg. filemap_get_folio() also got nudged to do
> charge to the thread leader's memcg. guest_memfd uses
> filemap_get_folio() so gmem also charges the thread leader's memcg.
>
> set_active_memcg() could be a workaround but that seems awkward.
> (Looking at get_mem_cgroup_from_mm(), maybe the part that considers the
> active memcg should be refactored out of get_mem_cgroup_from_mm().)
>
> For shmem, is charging the thread leader and ignoring the configured
> memcg a bug or feature? Now that shmem has already been charging the
> thread leader, is changing that okay or is it a userspace breaking
> change?
>
> == Sending fds is a problem for us too
>
> We have exactly the issue wrt sent fds that Mike raised. Continuing the
> scenario from above, we always want the guest to be charged for the
> allocations even if the other process (a little like virtio-vsock),
> touches the memory first.
>
> I think for IOMMU_IOAS_MAP_FILE it is a bit more obvious that the file
> being mapped by IOMMU_IOAS_MAP_FILE doesn't really belong to the
> mapper. When the fd is sent, it isn't that clear to the kernel who the
> owner is.
>
> == Fixing this...
>
> I would prefer all fds (memfd, tmpfs, HugeTLB, guest_memfd, etc), to
> have the same way to handle this charging.
>
> Jacky (IIRC) had the idea of storing the memcg at fd creation time.
>
> When this was discussed at the guest_memfd biweekly, David raised the
> issue that if we were to track the memcg, there will be extra complexity
> since coming from memcg offlining.

Hi Ackerley,

Thanks for the detailed explanation.

Are you, or Jacky, already working on a fix for this issue? Or perhaps
you already have a better approach in mind. If so, I'd be happy to drop
my patch series and let you take this forward, so we don't duplicate
effort.

>>> --
>>> Cheers,
>>>
>>> David
>> --
>> Sincerely yours,
>> Mike.

-- 
Best regards,
Hongfu


