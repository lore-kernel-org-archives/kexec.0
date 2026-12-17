Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC9F606A31D
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 08:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RxXAFiGW;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EHiKhcPQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:Cc:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7ebKMRjEcF1wJr+61ogFohQl5SqX2SDwphll5RJAwws=; b=RxXAFiGWJZBkB9
	Ktu7Ua2bh7PBE6U5uP8yNbkamCsltqjKGfNVCijmNHO/KeUGSjnf14oJmK16a5YzvWRJKVQMHyaSO
	QKLM/8M7/ojptaQWCkT3709YqqHzyblY+WzJX+RBUxI+BUoVZbppZxu3tKKGt1sSWJSGRoswBJ9sh
	95GTtIL94qlgZBirhi132S3kmTSHl0XX4ipR/FCHotZOah5lTF+zOO5WbC4JNYrJ/1fZXRIb9GkOi
	WYYEOnbBnryXYCfoZ7k7G304FAeF4uLGupb1d6amvXWQhxld7f5LSxm4w9JZ1CVNR0eWo9CK5OUcS
	ohEeP7Nmbj0jWZLtLFiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6RO-0000000G1FV-27WY;
	Thu, 17 Dec 2026 08:02:18 +0000
Received: from out-140.mta0.migadu.com ([2001:41d0:1004:224b::8c] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6RL-0000000G1Ez-27hG
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 08:02:16 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=24QhpWvum6DPOHsxi4P0+VkkeSCAmIJOtX6an49BR0U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797494533; v=1; x=1798099333;
 b=EHiKhcPQF1sjzp77ZDDEVpD/ls5L77JI/qfEsSNMtksBYOYBl+h5XMYhK+PXQJtSR58XxXDj
 Gm2KlPxrgj0S+X9m1UwPqmBqgNXHavUcp85eEknwCiTjS03ypjrEQKdL/JM18w/IjqOcQ840L1V
 pW6eZlVZo1TBkrF2i3HsFDtE=
X-Envelope-To: kexec@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id b5b61dad513a4685;
	Thu, 17 Dec 2026 08:02:12 +0000
X-Mizu-Trace-ID: b5b61dad513a4685
X-Migadu-Flow: FLOW_OUT
Message-ID: <ced5c32e-2d5f-4bf9-b97c-0e063fea38ad@linux.dev>
Date: Thu, 17 Dec 2026 16:02:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: hongfu.li@linux.dev, dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
 kexec@lists.infradead.org, Hongfu Li <lihongfu@kylinos.cn>,
 media-ci@linuxtv.org
Subject: Re: [PATCH 3/3] mm/hugetlb_cgroup: fall back to root when the mm has
 no owner
To: sashiko-reviews@lists.linux.dev, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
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
 "Gregory Price (Meta)" <gourry@gourry.net>, Dave Airlie <airlied@redhat.com>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <20261215-b4-for-memfd-cgroup-v1-3-124d43ed4e63@kylinos.cn>
 <sashiko-outbox-272770@kernel.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <sashiko-outbox-272770@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_000215_690347_19BF2831 
X-CRM114-Status: GOOD (  16.19  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 12/16/26 18:37, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mm: root_h_cgroup fallback in hugetlb_cgroup_from_mm() bypasses
>    limits
> --
>
> commit 0e8b7876cefb8cc561d577cf657073e58370e6df
> Author: Hongfu Li <lihongfu@kylinos.cn>
>
> mm/hugetlb_cgroup: fall back to root when the mm has no owner
>
> This commit changes hugetlb_cgroup_from_mm() to return root_h_cgroup instead
> of NULL when mm->owner is NULL, and removes the resulting NULL check in
> __hugetlb_cgroup_charge_cgroup().
>
>> diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
>> index 67446ad417571..51a62f4c4f09b 100644
>> --- a/mm/hugetlb_cgroup.c
>> +++ b/mm/hugetlb_cgroup.c
>> @@ -292,7 +292,7 @@ static struct hugetlb_cgroup *hugetlb_cgroup_from_mm(struct mm_struct *mm)
>>   	if (mm)
>>   		task = rcu_dereference(mm->owner);
>>   #endif
>> -	return task ? hugetlb_cgroup_from_task(task) : NULL;
>> +	return task ? hugetlb_cgroup_from_task(task) : root_h_cgroup;
>>   }
>>   
>>   static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
>> @@ -307,11 +307,6 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
>>   again:
>>   	rcu_read_lock();
>>   	h_cg = hugetlb_cgroup_from_mm(mm);
>> -	if (!h_cg) {
>> -		rcu_read_unlock();
>> -		ret = -ENOMEM;
>> -		goto done;
>> -	}
>>   	if (!css_tryget(&h_cg->css)) {
>>   		rcu_read_unlock();
>>   		goto again;
> [Severity: High]
> Does falling back to root_h_cgroup allow an unprivileged process to bypass
> hugetlb cgroup limits?
>
> Commit 5e8c440eea2e ("mm/hugetlb_cgroup: charge faults to mm->owner")
> deliberately failed the charge when mm->owner is NULL because root_h_cgroup
> cannot have limits set (hugetlb_cgroup_write() rejects root with -EINVAL).
>
> A confined process can create a hugetlb memfd, fork a child that maps it
> with MAP_SHARED | MAP_NORESERVE, and hold the child's mm_users across
> process_vm_writev() while the child exits.  mm_update_next_owner() then
> clears mm->owner to NULL while the mm and VMA remain alive.
>
> Subsequent remote faults (pin_user_pages_remote() -> hugetlb_no_page() ->
> alloc_hugetlb_folio()) charge root_h_cgroup and populate the shared memfd
> page cache, letting the parent use those hugepages with zero charge to its
> cgroup and exhaust the global hugetlb pool.
>
> For the iommufd case described in the commit message, userspace can already
> transfer pages->source_mm across exec or fd handoff via
> IOMMU_IOAS_CHANGE_PROCESS instead of falling back to root_h_cgroup globally.

Patch 3/3 does not match the behavior introduced by commit 5e8c440eea2e
("mm/hugetlb_cgroup: charge faults to mm->owner"), which deliberately
fails the charge when mm->owner is NULL. I will drop patch 3/3 in v2.

-- 
Best regards,
Hongfu


