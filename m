Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644EA606A333
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 16:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BcY6k5Mi;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZG7AmZwX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:MIME-Version:References:
	In-Reply-To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=; b=BcY6k5Mi/lyF/6LKg9kapQ2xx+
	nDGBoKpK0qAItOEkv4SBtPok78uApxUZqQJ2f497H3gCYvmnAzaUSSWZgdVHOuQ9cgUhqCLSlHsyl
	QWoxyU6T35p+sNnQNkyLliHfBFzYFt9+kf6zhSDPTokbbXyUMncNmBOeZZg6s3uzoo6/aeK6rmCzi
	b9oc4og0+T1Q55hL1A9LqgxhwMIDgyB2C1pJEgQepfBfLwt6R6c87z4Rfof/RO8ehLjqSQdaWRtE4
	JdssSorB9nBnUBTOe96dWN4IKzGSRhaIDT2c57otpvg0wr5kKOArm6VWYyzBUa0T16ZBMOGfqAfxO
	cwYOt/8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeE5Q-0000000HJlG-11wz;
	Thu, 17 Dec 2026 16:12:08 +0000
Received: from mail-qv1-xf31.google.com ([2607:f8b0:4864:20::f31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeE5O-0000000HJkm-0HUP
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 16:12:07 +0000
Received: by mail-qv1-xf31.google.com with SMTP id 6a1803df08f44-92446832f5cso7353526d6.3
        for <kexec@lists.infradead.org>; Thu, 17 Dec 2026 08:12:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797523924; cv=none;
        d=google.com; s=arc-20260327;
        b=XwlyEXutfZgy1h9PtvARUV/iLeUjB/qQWvimwyCveDY9NRhl1IO5cH9+CVXDWtEv+A
         t1BrImsS/XZr27ZUpXQT2ZNuRsmtJfN0agm2lQwLB2HylTZfQ70MI+IJmoFe8q95rM4S
         D+/O9e0B1dXgW3sOBE5PScfIBmK0k6/cD/zDZEDQnC3whBuNHlHZyGyxugQv7u7bvdkK
         JSihd18QKtJzWQ/SpYm+H+rKwbbkCjyQ0rPprM+chTMkglCDkbjmQRyUpUiET7MnZBRo
         89KPMqHxIuKVp5M17oCoWXUhfH6BO7buI+mNHylvxp4Jc4T7fcg/8nnK1AfSghNwhX1m
         c2jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
        fh=EAZY0JK8PSRoGl3CtBIB0wuB1LLzILqYDpXrwN0cnqA=;
        b=MNYNifGe0D1946KXWxJEH7JVYU47DlSzdVlkWYoOVkoNv4qC/lDrr3rA/dHPr1j9wY
         t2CdElfClvQxtf/smrbEQEleFSVlS9ILvrp+ll8TBnB6AbfTmsoI+wi5EoZnAF25dK5T
         54pH0tLY572SUT8OhdsQ33fgDVj34QkPBpeYcerSLoFELbVDHrozH7mDTDM/mmd8nif+
         zl3nFOqXkS89xOq/IZb2d1NW0+FUGu0OIfJbq0+6f0LkAwqMyGo2YE21yGJpLJIAi85o
         0lnklSwZoHMkkrvlM1rPsT7DVNzwi9SE6Arox53RGp4St7VKF3U4d5gOsmImW2SdmIBM
         zwfg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523924; x=1798128724; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
        b=ZG7AmZwX+c/PK5V1Dn1tjxSRnwgbzu5TddQAWPQwMtG/neFbo4zNdSjJ9CFJMSiWkI
         8Oc5Lb1x9qTZJ5DHy5MhVjr02+XDfPuTkqOYphNbdiKv5JKi9MaF7YUZ53RxV8DQvWht
         /caPOef87wh9iPZtsOgxSzbiaK45aUVjWfVGgphJ7IbFK1iGqHa+0bNviF4Zv1noBf3o
         g4A9Brl/vd6l39Eh3dMKToLVhhzKak2loMgIm3+137hU1JwxJ7n/7keJ5/WF1BUpjY/v
         QjrhH+/HnFl1WC3GzncpZtMni/lMLFeWLW4AmS/k72EvK5f6gxG99qP7HcPmtdm/QHIi
         1kAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523924; x=1798128724;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
        b=nHdwTOuRMhE3pFLa6yKY6zM6X2oBAwNv5bVm3rwAbeC7MXIdQxh0LE7xQIORqUpmoS
         KRW1l4IIADjYRjAuFfL3Rhz745uWXbjBzH0lPtF4KBQlEc5qvESoy5mq28BwqQHHDyRB
         +8L0LS4dHgXmkws4yzgb1RdSbObZwNw5d8NNs7IkdVQnYk4rYhQ8WDS4w01XpxwKyw0r
         S/wf9gC6EliTRpiIAJwm+j3wBBpn06W0/fh/Ry9rH+jaJ6bkfQ+is6Q/f5nBPN/fbfQv
         RQox3hdbepLIKZA+m1wYntTTJacWIcAOGZbDt2wEnkG4RiilNdwrsdwyV7CRVqCkxZD1
         WjWg==
X-Forwarded-Encrypted: i=1; AL+hErFlfnRabwboV5ned5cTH1rQEb01vYarQ1TbH4dD3Ki6ckZB4M0wxO0Jes7O73SDuU8wQi7eUw==@lists.infradead.org
X-Gm-Message-State: AB4q+uF4rX5MeLstndH8Jbh56htrrt+y5Cv0m/h7HnJ70bmty9gM+r5r
	tQK2kmJUTejxxdvruq2lgdBnFPFiDu/Zr1w5heYioAgNj90NlxOMOCbBJ8zwQA69YFSoY1/A69A
	PE6tlu0gO8r+NybJ8ATaJQsM6rEOXzCDHjVJEykTd
X-Gm-Gg: AZFdTZfWC3y6Cg3j7ku3GQgVF3zInHrLqccJUDkhqSm1oZERpizC4A6KKeGjPDvvvH1
	rMRvC8ETP+lU3PM9Zp0jKPyzrqQ597Ot/HjqljOPQ7/XLUgxrrftZv4I6sLiJi4fHPVfE9iHTz0
	9XHkhZbffxqpJazjfJyPdbMVjaFLLcSk9+q0+aiIHob4evy5Miqlh82qW/XMKEXnEnmBb0gG4UC
	D5T91LSUJ0uUO56iUibP7or+uQGdZcRnPrK+38GX8f1S1gPsHubF2we3toYMIdOQmBLmptKiU0/
	OXixDTbcSi1l/Q4aeibAMl9efkj+W+0EJdX+oCfKaHpVHN0+hS158x4bx/MyzCUagmR0oSXnKWp
	/qYdmWcVxY1awLONH5TiH1YDmJjrhWValWMNUnSRlXYkD9OgJ4Yb3Ic/lKCXhfm5g4p3d+GJOtF
	ZSYTJxP3Uw6oo=
X-Received: by 2002:a05:6214:428f:b0:923:eb8e:ac27 with SMTP id
 6a1803df08f44-92453389733mr41643716d6.39.1797523922802; Thu, 17 Dec 2026
 08:12:02 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:12:01 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <ayPy3eSzEWcAfZCw@kernel.org>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <a970129a-57eb-4771-82d9-5089b0464b9a@kernel.org> <9c324260-0022-4d1a-9318-d430e118249d@linux.dev>
 <31673a10-a223-40c4-8800-fa4ffaca0741@kernel.org> <ayPy3eSzEWcAfZCw@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:12:01 -0800
X-Gm-Features: Aa3M54opDRC95X4m46Y5cQ1Nuqcy0vYuIrCiwbZRyFAjv-6gCADK-FxxbpGg9cU
Message-ID: <CAEvNRgF_rv2-bd2fQK7a+UP+fp60tqCOHFP=9E+KvkdKwD4wqQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] iommufd: charge memfd folios to the mapping owner's cgroups
To: Mike Rapoport <rppt@kernel.org>, "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hongfu Li <hongfu.li@linux.dev>, Gerd Hoffmann <kraxel@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, Kevin Tian <kevin.tian@intel.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, "Gregory Price (Meta)" <gourry@gourry.net>, 
	Dave Airlie <airlied@redhat.com>, dri-devel@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>, 
	Luca Boccassi <luca.boccassi@gmail.com>, jackyli@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_081206_125587_7E123767 
X-CRM114-Status: GOOD (  32.24  )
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
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mike Rapoport <rppt@kernel.org> writes:

> On Thu, Dec 17, 2026 at 10:33:28AM +0100, David Hildenbrand (Arm) wrote:
>> On 12/17/26 09:36, Hongfu Li wrote:
>> >
>> > =E5=9C=A8 12/17/26 16:05, David Hildenbrand (Arm) =E5=86=99=E9=81=93:
>> >> On 12/15/26 11:29, Hongfu Li wrote:
>> >>> A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
>> >>> IOAS has no iommu_domain attached. An IOAS that only serves emulated=
-IOMMU
>> >>> devices, such as an mdev, has no such domain, so the first access ca=
n come
>> >>> from a kernel thread instead, for example vfio_dma_rw() in the i915 =
GVT-g
>> >>> worker.
>> >>>
>> >>> memfd_alloc_folio() then allocates the missing folios, and the huget=
lb
>> >>> reservation and folio charges resolve their target cgroups from
>> >>> current->mm. For a kernel thread current->mm is NULL, so the memcg c=
harge
>> >>> lands in root_mem_cgroup and the hugetlb cgroup charge in the worker=
's own
>> >>> hugetlb cgroup (usually root), instead of the mapping owner's cgroup=
s. A
>> >>> process confined to a hugetlb or memory cgroup can then bypass
>> >>> hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.
>> >>>
>> >>> The series makes the folio charges use the mm that owns the mapping:
>> >> Is that only a hugetlb problem or also an ordinary memfd->shmem probl=
em?
>> >
>> > It is also an ordinary shmem memfd problem. Patch 1 handles the hugetl=
b
>> > case, and patch 2 handles the shmem memfd case.
>>
>> Ah, I missed that piece, thanks.
>>
>> >
>> >> Charging to the owner is just like what we do during ordinary GUP, ri=
ght?
>> >
>> > Yes, charging to the owner is what ordinary GUP/faults do: when a
>> > fault or GUP faults in a page for an mm, the charge is resolved from t=
hat
>> > mm (vma->vm_mm / mm->owner), not from the task that triggers it.
>> >
>> > The memfd folios are populated without going through a VMA fault, so t=
he
>> > series uses the mapping owner's mm recorded in iopt_pages->source_mm:
>> > patch 1 passes it down for the hugetlb charge, and patch 2 sets the ac=
tive
>> > memcg to the memcg of its owner for the shmem charge.
>>
>> Ok, so the general idea of not charging the caller makes sense to me.
>>
>> ... but passing in an MM to memfd_pin_folios for charging purposes? That=
 looks a
>> bit odd to me. Why not pass in a memcg?
>>
>> But I also wonder: shouldn't we have a different mechanism to set/rememb=
er who
>> the memcg of a memfd is?
>
> It gets even more interested if memfd is sent with SCM_RIGHTS. The memcg
> charge remains behind which is an issue for systemd's fdstore AFAIU.
> Adding Luca as well.
>

+1 Google does have this issue too, in the context of guest_memfd (or
guest memory in general).

>> I have the faint recollection that this was raised before by Ackerley re=
garding
>> guest_memfd. Let me CC him if he remembers what I have in mind.
>>

Yes, thanks for reaching out! Jacky and I raised a subset of this
issue.

=3D=3D How we had this issue with guest_memfd

* guest_memfd is used for guest (VM) memory
* We want allocations to be charged to the guest's memcg instead of the
  VMM's memcg
* We initially did the allocations in thread configured with the guest
  memcg, only to find that it still gets charged to the thread group
  leader's memcg (in our case the VMM's memcg)
* Why: all threads share the same mm, filemap_get_folio() charges
  current->mm's memcg, which is the VMM's memcg

=3D=3D Why I think this issue exists

I agree with David, I think memfd_pin_folios()'s oddness begins with
mem_cgroup_charge(), which accepts mm instead of the memcg directly.

This nudges callers to make allocations in the entire thread group to go
to the thread leader's memcg. filemap_get_folio() also got nudged to do
charge to the thread leader's memcg. guest_memfd uses
filemap_get_folio() so gmem also charges the thread leader's memcg.

set_active_memcg() could be a workaround but that seems awkward.
(Looking at get_mem_cgroup_from_mm(), maybe the part that considers the
active memcg should be refactored out of get_mem_cgroup_from_mm().)

For shmem, is charging the thread leader and ignoring the configured
memcg a bug or feature? Now that shmem has already been charging the
thread leader, is changing that okay or is it a userspace breaking
change?

=3D=3D Sending fds is a problem for us too

We have exactly the issue wrt sent fds that Mike raised. Continuing the
scenario from above, we always want the guest to be charged for the
allocations even if the other process (a little like virtio-vsock),
touches the memory first.

I think for IOMMU_IOAS_MAP_FILE it is a bit more obvious that the file
being mapped by IOMMU_IOAS_MAP_FILE doesn't really belong to the
mapper. When the fd is sent, it isn't that clear to the kernel who the
owner is.

=3D=3D Fixing this...

I would prefer all fds (memfd, tmpfs, HugeTLB, guest_memfd, etc), to
have the same way to handle this charging.

Jacky (IIRC) had the idea of storing the memcg at fd creation time.

When this was discussed at the guest_memfd biweekly, David raised the
issue that if we were to track the memcg, there will be extra complexity
since coming from memcg offlining.

>> --
>> Cheers,
>>
>> David
>
> --
> Sincerely yours,
> Mike.

