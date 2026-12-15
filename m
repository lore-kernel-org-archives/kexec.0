Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EEC606A31F
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 11:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KNkHiLGN;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NWCV/rfH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MP6A6CVbft4bTYP+E0k7Pk4QVSwBS3f64fbUHI+huEU=; b=KNkHiLGNsFu3rk
	nxU7FAU+BQndiRHp1qfs2DvxUzgqEkDQb3DvTVv1xRZLCJZ3gUq7FqVUang8NfaqVa2v+JJ8K5sCX
	IeUNMSYD98R+RdZYxTC+lA8i2TW6M+CpGk3vMTmrtpBB93JKmJmgXBkM6iKNzbsD64alSPICuL/65
	azxirAze1ik/VpzskLz4PJb094unr0OR/knlXSHbpNiguY3jm3wTOWXkO+buvLT6uxgVigvNtUG72
	RB0TbGKdCvStXIBM8ubIvULgCeqv3nij6EgM4VvvuLWVhXTc61lIEyZBaLfb0UX4ODGFMUggLVZD2
	+WTiUhO+VhQlE33JbUYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQzC-0000000ALss-1aN4;
	Tue, 15 Dec 2026 11:46:26 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQz5-0000000ALrc-3tNN
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 11:46:25 +0000
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UK5f3546530;
	Tue, 15 Dec 2026 11:46:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=MP6A6C
	Vbft4bTYP+E0k7Pk4QVSwBS3f64fbUHI+huEU=; b=NWCV/rfHGMT0+3lTVFWfjD
	JrpHUF8AfB/ByzF7csrVjcc4tDZ2Z+bpsy+T3CiyzfykrW0CCXrP94nmdURUsEbd
	jaivcvEHRJkXiZIHJgi3yx49xYbmZFPeO0KGy7k8Ht8dHg140n1IgXUKCByySSjg
	j23n28JasDC0ERPedXC4OfbolwuWPOrpw20WQEwPd6Jls7G4ufvSCpXJC28B4hdj
	FbwIIQ0hnJo88RzmNDGQfxN4rFcHtJuL9Oi1hmVKQfsP2hkPHZl5cNxhsx4XEM6L
	xrv0MgdGQg5AiPAJzkzXQFpHS0v5HC/vfF/73EfSlhDKJZfVuJHWenmFwNNbKzXw
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmecme-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 11:46:18 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFABRbe3766158;
	Tue, 15 Dec 2026 11:46:17 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k308x2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 11:46:17 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFBkGrq65929550
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 11:46:16 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1E8AF58045;
	Tue, 15 Dec 2026 11:46:16 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8694A58054;
	Tue, 15 Dec 2026 11:46:15 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 11:46:15 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:16:15 +0530
From: Jyoti Gupta <jyoti@linux.ibm.com>
To: =?UTF-8?Q?HAGIO_KAZUHITO=28=E8=90=A9=E5=B0=BE=E3=80=80=E4=B8=80?=
 =?UTF-8?Q?=E4=BB=81=29?= <kazuhito.hagio@nec.com>
Cc: kexec@lists.infradead.org, Venkat Rao Bagalkote
 <venkat88@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v4] ppc64: fix vtop translation when a page table spans
 multiple pages
In-Reply-To: <TYKPR01MB592895EAAA6DA7363D6105B1EA84532@TYKPR01MB592895.jpnprd01.prod.outlook.com>
References: <20261201094941.388732-1-jyoti@linux.ibm.com>
 <TYKPR01MB592895EAAA6DA7363D6105B1EA84532@TYKPR01MB592895.jpnprd01.prod.outlook.com>
Message-ID: <8a51f646666c90e3dc3f59e787a9eb50@linux.ibm.com>
X-Sender: jyoti@linux.ibm.com
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b21288a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=JfrnYn6hAAAA:8 a=vj-BuH0yYZl5lqQm7HAA:9 a=CjuIK1q_8ugA:10
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: n15akR-ujTXqDgj4E5snHG3-kc-xxJ3y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX5hApxiEVUpru
 e2vi9yMhvS2Gyxzn/LU8zPA4Q+zwAttYnVXrK0oPq4eN8oys5/8/DNfvMyU93pJeBxYVhnfrUFc
 MquUwsNSEMWth2zi2bzWhN2kwHG62T4=
X-Proofpoint-GUID: n15akR-ujTXqDgj4E5snHG3-kc-xxJ3y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX/J4wtMDPORBK
 a0nPjsbs+o4bAAbYbpqiRf9nJA9j5euFyEnBPIhSYw2E8W3pwG5IA5b6PT/oOK25J0w2XbJtI1g
 X653t7h6JjIdqjjp89SsQgLXTNjNVP4PpUfgG1bwi6SuexQmUjmB1+aT/Im1W3lglkUfkg+0K+w
 dXfH25GRIa4k9hhtD/f7ZRgBj38rR4BAI0Z2A0mSidGqHvnLR6y9M5Rbp3duH5LwoxSPG6Ex9q5
 +tNWNl8nG81Xb8zdGtUxbjVk3uxZCO3FqLwKunX2VVU55gmiHFcjVoyTfwxZKQwKJxQquNoDaAW
 3cpz68Y6KEt6h/hyj0aP3A76rEGeMNJ0SRa5+VVYVtAt54Wng9oMH1MGiZ0spyoyLXzF8SYwu/Z
 WhdiqXiShI0LZ5xapWMsUzWO3b7rfgZ1R1PK2y7xQCs0kz8XfiJYYDg6wT40LusNpNHQldnnvrb
 xzM8H9oTK0qZZTGjG2A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_034620_112883_613F5E96 
X-CRM114-Status: GOOD (  37.62  )
X-Spam-Score: -2.6 (--)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-11 08:25, HAGIO KAZUHITO wrote:
> Hi Jyoti,
> 
> thank you for the patch.
> 

Hi Kazuhito,

Thanks for the review and the suggestion.

>> -----Original Message-----
>> From: kexec <kexec-bounces@lists.infradead.org> On Behalf Of Jyoti 
>> Gupta
>> Sent: Tuesday, December 1, 2026 6:50 PM
>> To: kexec@lists.infradead.org
>> Cc: Venkat Rao Bagalkote <venkat88@linux.ibm.com>; Sourabh Jain 
>> <sourabhjain@linux.ibm.com>
>> Subject: [PATCH v4] ppc64: fix vtop translation when a page table 
>> spans multiple pages
>> 
>> ppc64_vtop_level4() reads the page containing the start of each page
>> table (PGD/PUD/PMD/PTE) into info->page_buf and then indexes into it
>> using PAGEOFFSET() of the entry address. This is only correct when the
>> whole table fits within a single page. For a larger table, an entry
>> beyond the first page is read from the wrong place, giving a bad
>> translation.
>> 
>> This happens at the PGD level on ppc64 with the Radix MMU and 4K 
>> pages,
>> where the PGD has 8192 entries * 8 bytes = 64KB (16 pages). For the
>> vmemmap address 0xc00c000018000000:
>> 
>>   PGD index    = (vaddr >> 39) & 0x1fff = 6144
>>   Entry offset = 6144 * 8 = 49152 (13th 4KB page of the PGD)
>> 
>> makedumpfile reads only the first 4KB page, which holds entries 0-511,
>> and indexes it with PAGEOFFSET() = 0, so it picks up entry 0 instead 
>> of
>> entry 6144. With 64K pages the PGD is exactly one page, so the bug is
>> not seen, though it could be if the kernel increases the number of PGD
>> entries.
>> 
>> Fix this by reading the page that actually contains the entry being
>> looked up, rather than the page at the start of the table.
> 
> This looks good, but I thought of another way.  Is it possible to 
> remove
> the info->page_buf and just read the entry size?
> 
> It looks like info->page_buf is used only in ppc64_vtop_level4() and 
> each
> page is used for ULONG() only once.  The other architectures read just
> ulong size.
> 
> readmem() internally reads a whole page after all, but the size of 
> memcpy()
> will be reduced.  (Maybe it will not be different in time.)  Probably 
> the
> code will be simpler, ones for the other tables (PUD, PMD and PTE) will
> also be consistent naturally.
> 
> What do you think?

Yes, I think that is a better approach. As you noted, page_buf is used
only in ppc64_vtop_level4() and each page is used for a single ULONG(),
so reading just the entry is enough.

For v5, I plan to:
  - read each PGD/PUD/PMD/PTE entry directly with readmem() using the
    entry address and sizeof(ulong)
  - remove info->page_buf completely: the allocation in
    ppc64_vtop_level4(), the field in makedumpfile.h and the free() in
    makedumpfile.c

I will send v5 once that is done.

Thanks,
Jyoti Gupta

>> With the current index sizes the PUD, PMD and PTE tables always fit in
>> one page, so the problem cannot be triggered at those levels. They are
>> changed as well to keep all levels consistent and robust against 
>> future
>> changes in table sizes or page-size configurations; there is no change
>> in behavior at those levels today.
>> 
>> Before the fix (Radix MMU, 4K pages):
>> 
>>   # ./makedumpfile -c -d 31 /proc/vmcore /tmp/vmcore
>>   The kernel version is not supported.
>>   The makedumpfile operation may be incomplete.
>>   Checking for memory holes                         : [100.0 %] |
>>   WARNING: Invalid free page order: pfn=234383, 
>> order=2305843009213693953, max order=12
>>   WARNING: Invalid free page order: pfn=3c0c5b, 
>> order=3319433498405634048, max order=12
>>   WARNING: Invalid free page order: pfn=5b0950, 
>> order=3319433532765372416, max order=12
>>   readpage_elf: Attempt to read non-existent page at 0x18000000.
>>   readmem: type_addr: 0, addr:c00c000018000000, size:32768
>>   __exclude_unnecessary_pages: Can't read the buffer of struct page.
>>   create_2nd_bitmap: Can't exclude unnecessary pages.
>> 
>>   makedumpfile Failed.
>> 
>> After the fix:
>> 
>>   # ./makedumpfile -c -d 31 /proc/vmcore /tmp/vmcore
>>   The kernel version is not supported.
>>   The makedumpfile operation may be incomplete.
>>   Copying data : [100.0 %] / eta: 0s
>> 
>>   The dumpfile is saved to /tmp/vmcore.
>> 
>>   makedumpfile Completed.
>> 
>> Reported-by: Venkat Rao Bagalkote <venkat88@linux.ibm.com>
>> Closes: 
>> https://lore.kernel.org/all/c6b26023-c629-4f09-a449-dffeaba06082@linux.ibm.com/
>> Suggested-by: Sourabh Jain <sourabhjain@linux.ibm.com>
>> Signed-off-by: Jyoti Gupta <jyoti@linux.ibm.com>
>> ---
>> Changelog:
>> v3->v4:
>>  - Update Closes: tag to point to the lore.kernel.org thread.
>> 
>> v2->v3:
>>  - Add before/after makedumpfile output (Radix MMU, 4K pages).
>>  - Add Suggested-by tag.
>> 
>> v1->v2:
>>  - Expand the commit message: explain the Radix MMU 4K-page PGD case
>>   with the vmemmap address example.
>>  - Explain that PUD/PMD/PTE are changed only for consistency, with no
>>   behavior change today.
>>  - Add Reported-by: and Closes: tags.
>> 
>> Testing:
>>  -Tested on both 4K and 64K page size configurations.
>> ---
>>  arch/ppc64.c | 16 ++++++++--------
>>  1 file changed, 8 insertions(+), 8 deletions(-)
>> 
>> diff --git a/arch/ppc64.c b/arch/ppc64.c
>> index 8ad9d6e..53b0004 100644
>> --- a/arch/ppc64.c
>> +++ b/arch/ppc64.c
>> @@ -397,8 +397,8 @@ ppc64_vtop_level4(unsigned long vaddr)
>> 
>>  	level4 = (ulong *)info->kernel_pgd;
>>  	pgdir = (ulong *)((ulong *)level4 + PGD_OFFSET_L4(vaddr));
>> -	if (!readmem(VADDR, PAGEBASE(level4), info->page_buf, PAGESIZE())) {
>> -		ERRMSG("Can't read PGD page: 0x%llx\n", PAGEBASE(level4));
>> +	if (!readmem(VADDR, PAGEBASE(pgdir), info->page_buf, PAGESIZE())) {
>> +		ERRMSG("Can't read PGD page: 0x%llx\n", PAGEBASE(pgdir));
>>  		return NOT_PADDR;
>>  	}
>>  	pgd_pte = swap64(ULONG((info->page_buf + PAGEOFFSET(pgdir))), swap);
>> @@ -418,8 +418,8 @@ ppc64_vtop_level4(unsigned long vaddr)
>>  	if (info->l3_index_size != 0) {
>>  		pgd_pte = pgd_page_vaddr_l4(pgd_pte);
>>  		page_upper = (ulong *)((ulong *)pgd_pte + PUD_OFFSET_L4(vaddr));
>> -		if (!readmem(VADDR, PAGEBASE(pgd_pte), info->page_buf, PAGESIZE())) 
>> {
>> -			ERRMSG("Can't read PUD page: 0x%llx\n", PAGEBASE(pgd_pte));
>> +		if (!readmem(VADDR, PAGEBASE(page_upper), info->page_buf, 
>> PAGESIZE())) {
>> +			ERRMSG("Can't read PUD page: 0x%llx\n", PAGEBASE(page_upper));
>>  			return NOT_PADDR;
>>  		}
>>  		pud_pte = swap64(ULONG((info->page_buf + PAGEOFFSET(page_upper))), 
>> swap);
>> @@ -438,8 +438,8 @@ ppc64_vtop_level4(unsigned long vaddr)
>> 
>>  	pud_pte = pud_page_vaddr_l4(pud_pte);
>>  	page_middle = (ulong *)((ulong *)pud_pte + PMD_OFFSET_L4(vaddr));
>> -	if (!readmem(VADDR, PAGEBASE(pud_pte), info->page_buf, PAGESIZE())) 
>> {
>> -		ERRMSG("Can't read PMD page: 0x%llx\n", PAGEBASE(pud_pte));
>> +	if (!readmem(VADDR, PAGEBASE(page_middle), info->page_buf, 
>> PAGESIZE())) {
>> +		ERRMSG("Can't read PMD page: 0x%llx\n", PAGEBASE(page_middle));
>>  		return NOT_PADDR;
>>  	}
>>  	pmd_pte = swap64(ULONG((info->page_buf + PAGEOFFSET(page_middle))), 
>> swap);
>> @@ -456,8 +456,8 @@ ppc64_vtop_level4(unsigned long vaddr)
>>  	pmd_pte = pmd_page_vaddr_l4(pmd_pte);
>>  	page_table = (ulong *)(pmd_pte)
>>  			+ (BTOP(vaddr) & (info->ptrs_per_l1 - 1));
>> -	if (!readmem(VADDR, PAGEBASE(pmd_pte), info->page_buf, PAGESIZE())) 
>> {
>> -		ERRMSG("Can't read page table: 0x%llx\n", PAGEBASE(pmd_pte));
>> +	if (!readmem(VADDR, PAGEBASE(page_table), info->page_buf, 
>> PAGESIZE())) {
>> +		ERRMSG("Can't read page table: 0x%llx\n", PAGEBASE(page_table));
>>  		return NOT_PADDR;
>>  	}
>>  	pte = swap64(ULONG((info->page_buf + PAGEOFFSET(page_table))), 
>> swap);
>> --
>> 2.55.0

