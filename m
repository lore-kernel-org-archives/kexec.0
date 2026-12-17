Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C765F606A31D
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 13:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cdE08VRj;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BafcnlS2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7k4/ZnoUJO2xDlrmhPZNlGu2o6Q/T03oMYx4HekHjSg=; b=cdE08VRj2Zg7Gz577SsFO/0zQ+
	leJ4dz0rRVq8giHNJhTm4l95p3k0Ss6nquLbpUhtW+dXjVfGAs2mXSXN9nZpYQ0REKCssQ63lfkkv
	vHoJH/lTxaRewVnT40Vs0okkhwCHPeroXpRyHivvZoA6fdPTSysdU6XpUC4P+Vek3pyOFTUnm1INp
	ykZWdV7XKBpUDx0qX0U4YAWjzLwSKgL7wr315t+9BXL6Nn3PnnvR2vC89Vp8IksCD7dmqnenS/8bo
	wGQnSHenvgKygx6LpdvnKYYU3T1qqsa3J0HWhute74XTNziNYx+k9n1mQuf+7ZPOI5DTXQ6fMlJAF
	Op9TwyXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBug-0000000GwTi-29ZT;
	Thu, 17 Dec 2026 13:52:54 +0000
Received: from mail-ed1-x546.google.com ([2a00:1450:4864:20::546])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBud-0000000GwSx-0Qnh
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 13:52:52 +0000
Received: by mail-ed1-x546.google.com with SMTP id 4fb4d7f45d1cf-6ba810fb766so669207a12.0
        for <kexec@lists.infradead.org>; Thu, 17 Dec 2026 05:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797515568; x=1798120368; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7k4/ZnoUJO2xDlrmhPZNlGu2o6Q/T03oMYx4HekHjSg=;
        b=BafcnlS20j7Qx01P1/yFihk+u/w87OCiM1zGBw+y9illam+hAVRuczUoxBoZK3Puj+
         hXj8SmM778OQZHckSwcBCEMtq2K5C1nM9ZBYOj0wKGlMmmtkeGoWQIOXMj9M5bFKP07S
         OImcRX3ep/iD460QMmbak9Dd74klUq50CWfPb8urFiF05wkk+zDn5c1NXTvbeYpVMXOt
         Mnu3rHzZ74+Qcd+cE9X58SBYbM0tUmz+1SAVF8Ng61AnJIFSzli7VBU1UXhfwkxfP/Jx
         wmujfRx7B3SWwUGB9r4jRzaGOPPIk3Am6eXRWDHa37+hEygjBgKdnllc1UtoDCzMpAgz
         Sjiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515568; x=1798120368;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7k4/ZnoUJO2xDlrmhPZNlGu2o6Q/T03oMYx4HekHjSg=;
        b=Dyn9XgLJCmvj/gUWeyV5hmYg6MFTekb+GjXDXPTKscqYty+v5piC6kaGHlhIodQnV4
         pop6X688j0JuVpod9DQWZS4Mo2Q2pjDvp6UaGvvDVn20a39hc54pfcQGY8Mp/lh3Ynbw
         o4xLX8RaYFuMG6MkZFFRajBZVjj/5y2dxaej7i0BVL3hbLG3WaSLcD8cmaYECOH8xA+8
         Y82wK9AFSahGkHrkUjZqTYRB9CddKZpIafJyL+2EK+lP8MmvhFI/SEjJhI4NBlcYfHNj
         rNBNteuOCh4s9kk9aliKsa22chpa8sDR9x0Z6zQIlB2X5y++j2QLMS8qU6zzLdlD7Idm
         gAfQ==
X-Gm-Message-State: AB4q+uGd2jlI76x36yfo6MOk2DhEdaO4iw4xeoHj5GNdnB2ZE2ftKtc3
	qUSFwjbST22X2OWeI6gTz7t0qCWthPc9LMwaloVDZC9lbikDic220xnP/Y9Bdecl0OAOlftjZBu
	VA8uwQtuqngewXWLOdg==
X-Received: from edcqb14-n1.prod.google.com ([2002:a05:6402:c4ce:10b0:6bd:6f34:6fbd])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1d4a:b0:6bd:2ed4:d0fd with SMTP id 4fb4d7f45d1cf-6cb3576c7dcmr1181398a12.26.1797515567284;
 Thu, 17 Dec 2026 05:52:47 -0800 (PST)
Date: Thu, 17 Dec 2026 13:52:46 +0000
In-Reply-To: <f92620d2-8349-43e1-a1e5-8f5dd2a04ca4@redhat.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210074617.442306-1-tarunsahu@google.com> <f92620d2-8349-43e1-a1e5-8f5dd2a04ca4@redhat.com>
Message-ID: <9huzjyl8t3o1.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH] mm/memfd_luo: avoid invoking OOM killer when migrating
 folios out of CMA
From: tarunsahu@google.com
To: Mukesh Pilaniya <mpilaniy@redhat.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Mike Rapoport <rppt@kernel.org>
Cc: kexec@lists.infradead.org, chris@chrisdown.name, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_055251_188366_E8742B27 
X-CRM114-Status: GOOD (  33.05  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mukesh Pilaniya <mpilaniy@redhat.com> writes:

> Hi Tarun,
>
> I read the patch against linux-next; I did not run it.  The flag looks
> right for the migration target, but the comment and changelog promise a
> bit more than the patch does.
>
> On 10/12/26 1:16 pm, Tarun Sahu wrote:
>> memfd_luo_migrate_folio() migrates existing folios out of ZONE_MOVABLE
>> and MIGRATE_CMA (including KHO bootmem) before preservation using
>> GFP_USER | __GFP_NOWARN.
>> 
>> Because neither __GFP_RETRY_MAYFAIL nor __GFP_NORETRY is set, an order-0
>> migration target allocation (including order-0 folios produced after
>> splitting a large folio) can enter __alloc_pages_may_oom() and invoke
>> the global OOM killer when non-CMA ZONE_NORMAL has no reclaimable pages
>> left.
>> 
>> Preservation is a recoverable control-plane operation. If non-CMA memory
>> cannot be freed through direct reclaim and compaction, failing
>> preservation with -ENOMEM allows userspace to handle the failure
>> gracefully instead of killing unrelated tasks.
> I think that is true for the migration target, not for preservation as
> a whole.  memfd_luo_get_folio() fills every hole with an order-0
> shmem_get_folio(..., SGP_CACHE) allocation; under PF_MEMALLOC_PIN it is
> GFP_HIGHUSER with direct reclaim and no __GFP_RETRY_MAYFAIL, so both
> OOM paths are still reachable.
>
> The vmalloc array/realloc and the KHO metadata allocations are
> GFP_KERNEL and OOM-eligible too.  If OOM picks the caller there,
> .preserve() never returns and a memfd that another task still has open
> stays frozen (SHMEM_F_MAPPING_FROZEN).  Could the changelog be narrowed
> to the migration target, or the other sites covered too?  Skipping holes
> with SGP_NOALLOC would also remove the biggest source.

Good point. I will narrow the commit message to specifically cover the
migration target allocation in memfd_luo_migrate_folio() rather than
preservation as a whole.

Regarding hole-filling during preservation: rather than changing
existing sparse-memfd preservation behavior with SGP_NOALLOC, I agree it
would be better if hole allocations in memfd_luo_get_folio() also fail
with -ENOMEM instead of invoking the OOM killer when no memory is
available. Since memfd_luo.c already uses internal shmem helpers
via mm/internal.h, we could expose shmem_get_folio_gfp() internally
and pass __GFP_RETRY_MAYFAIL, e.g.:

diff --git a/mm/internal.h b/mm/internal.h
index ...
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1463,6 +1463,9 @@ int shmem_add_to_page_cache(struct folio *folio,
 			    pgoff_t index, void *expected, gfp_t gfp);
 int shmem_inode_acct_blocks(struct inode *inode, long pages);
 bool shmem_recalc_inode(struct inode *inode, long alloced, long swapped);
+int shmem_get_folio_gfp(struct inode *inode, pgoff_t index, loff_t write_end,
+			struct folio **foliop, enum sgp_type sgp, gfp_t gfp,
+			struct vm_fault *vmf, vm_fault_t *fault_type);

diff --git a/mm/shmem.c b/mm/shmem.c
index ...
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2689,9 +2689,9 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
  *
  * vmf and fault_type are only supplied by shmem_fault: otherwise they are NULL.
  */
-static int shmem_get_folio_gfp(struct inode *inode, pgoff_t index,
-		loff_t write_end, struct folio **foliop, enum sgp_type sgp,
-		gfp_t gfp, struct vm_fault *vmf, vm_fault_t *fault_type)
+int shmem_get_folio_gfp(struct inode *inode, pgoff_t index, loff_t write_end,
+			struct folio **foliop, enum sgp_type sgp, gfp_t gfp,
+			struct vm_fault *vmf, vm_fault_t *fault_type)

diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index ...
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -173,11 +173,13 @@ static int memfd_luo_migrate_folio(struct folio *folio)
 static int memfd_luo_get_folio(struct inode *inode, pgoff_t index,
 			       struct folio **foliop)
 {
+	gfp_t gfp = mapping_gfp_mask(inode->i_mapping) | __GFP_RETRY_MAYFAIL;
 	int err, retries = 0;
 	struct folio *folio;
 
 	for (;;) {
-		err = shmem_get_folio(inode, index, 0, &folio, SGP_CACHE);
+		err = shmem_get_folio_gfp(inode, index, 0, &folio, SGP_CACHE,
+					  gfp, NULL, NULL);
 		if (err)
 			return err;

>
> FWIW, migrate_longterm_unpinnable_folios() in mm/gup.c uses the same
> mask, and before that commit memfd_luo went through memfd_pin_folios(),
> so this was OOM-eligible before the Fixes commit too.

I will remove the Fixes tag, Agree, It does not make sense.

>> 
>> Add __GFP_RETRY_MAYFAIL to mtc.gfp_mask so the allocator still attempts
>> full direct reclaim, compaction, and retries, but skips the OOM killer
>> and returns -ENOMEM to the caller.
> -ENOMEM is right, since migrate_pages() failing does return it. But the
> comment makes reclaim sound more complete than it is;
> __GFP_RETRY_MAYFAIL just retries while reclaim is making progress.
>
Okay I will reword it. I am just trying to say

"__GFP_RETRY_MAYFAIL retries direct reclaim and compaction while
progress is made, then fails with -ENOMEM when MAX retries are done with
no progress instead of invoking the OOM killer."

So will also add it in inline msg.

>> 
>> Fixes: db8da4fd667e ("mm/memfd_luo: don't use memfd_pin_folios()")
>> Signed-off-by: Tarun Sahu <tarunsahu@google.com>
>> ---
>>  mm/memfd_luo.c | 8 ++++++--
>>  1 file changed, 6 insertions(+), 2 deletions(-)
>> 
>> diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
>> index b8b995f65e8c..91aa938299b8 100644
>> --- a/mm/memfd_luo.c
>> +++ b/mm/memfd_luo.c
>> @@ -138,8 +138,12 @@ static int memfd_luo_migrate_folio(struct folio *folio)
>>  {
>>  	struct migration_target_control mtc = {
>>  		.nid = NUMA_NO_NODE,
>> -		/* Not movable, so the target is neither in ZONE_MOVABLE nor CMA. */
>> -		.gfp_mask = GFP_USER | __GFP_NOWARN,
>> +		/*
>> +		 * Not movable, so the target is neither in ZONE_MOVABLE nor
>> +		 * CMA. Exhaust reclaim and compaction, but fail with -ENOMEM
>> +		 * instead of invoking the OOM killer.
>> +		 */
>> +		.gfp_mask = GFP_USER | __GFP_NOWARN | __GFP_RETRY_MAYFAIL,
> For an order-0 source this holds.  For a large one,
> alloc_migration_target() swaps in GFP_TRANSHUGE, which carries
> __GFP_MOVABLE; the target stays out of ZONE_MOVABLE/CMA only because the
> memalloc_pin_save() scope in memfd_luo_preserve_folios() strips it.
> Could the comment say so?  The OOM part still holds
> (__GFP_RETRY_MAYFAIL is not in __GFP_RECLAIM), and moving the pin scope
> here would be worse: the hole allocations before it need the same scope.

Good catch. I will update the comment to note that for large folios
alloc_migration_target() ORs in GFP_TRANSHUGE (which includes
__GFP_MOVABLE), and the caller's memalloc_pin_save() scope is what keeps
the target out of ZONE_MOVABLE and CMA.

~Tarun

>>  		.reason = MR_LONGTERM_PIN,
>>  	};
>>  	LIST_HEAD(source);
>
> -- 
> Regards,
> Mukesh Pilaniya

