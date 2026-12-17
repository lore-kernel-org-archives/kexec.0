Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F7D606A31D
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 06:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=erR2oOMv;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=EmFgJHG7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cVYIyI9hXI7iI4oMvdMGgEnlGS5YNE3RxLc6vi2Uue8=; b=erR2oOMvZazKWw
	C8uicKqbwlOW9psEJ3ygiWw2seY8FG1xO4SjQ3X9cWAmRIpLGV7IWQetY0+zN6pElNf2gOCbvyd+n
	9inE/2Ggjsu5MBJE+IVSu8QR0U2kfGikMqwblLxPm0BptKANlQSs8Uw2xytpYBLOOXAwWXIl3REKJ
	1VlKy1hlRr3vIiUaiiv7QuS/BnVJiucUqI+5pVFXfCdEaHpFYjIViaQgJz6cgg0URI2Ft32LR4EXh
	n1tTWH/EmfWNKUWFD57RPHJek7k14k7OrYNH2y/EiATGqwPUhHXXKZUuMP5fZBOPtXI+jUkPUjlTp
	Gpx+35ywrVoL3EYgU5yA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4im-0000000FqCA-41qH;
	Thu, 17 Dec 2026 06:12:08 +0000
Received: from canpmsgout09.his.huawei.com ([113.46.200.224])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4ih-0000000FqBT-3yYZ
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 06:12:07 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=cVYIyI9hXI7iI4oMvdMGgEnlGS5YNE3RxLc6vi2Uue8=;
	b=EmFgJHG7d+f4tTQpkiy6EPh4Z6IbBSTcNkKZxHeP8mOy8JwGfTG4+UTuNUlJfqPb2KpJsjlv9
	OJu9SM5IolkzbHMSvFLxJDg5YAQBWWS0/OAwWnhPn+x5lg0kBI5ZQFRPTaYRlNoknkpmoyzX3FV
	j9nMC28IEFGJWuTMSMoMWXk=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jqgPF4hsvz1cySj;
	Thu, 17 Dec 2026 14:10:09 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id EB2774057C;
	Thu, 17 Dec 2026 14:11:48 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 14:11:48 +0800
Message-ID: <1bf02c0c-f60f-4610-aa08-94cda08b8bb9@huawei.com>
Date: Thu, 17 Dec 2026 14:11:47 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] mm: memfd_luo: pick up seals added after preserve
 at freeze
To: Pasha Tatashin <tatashin@kernel.org>
CC: <rppt@kernel.org>, <pasha.tatashin@soleen.com>, <pratyush@kernel.org>,
	<shuah@kernel.org>, <akpm@linux-foundation.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <179721961025.2127881.7900370718141885444.b4-review@b4>
 <6e2e475d-6e95-4baf-a531-5b76d8e992b7@huawei.com>
 <179746008421.365485.9323261742568399381.b4-reply@b4>
From: "longwei (I)" <longwei27@huawei.com>
In-Reply-To: <179746008421.365485.9323261742568399381.b4-reply@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_221205_217275_344A8E3C 
X-CRM114-Status: GOOD (  18.09  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Thanks for the detailed answers.

We'll go with your suggestions and send a v3 shortly: reject
seal additions with -EBUSY while the mapping is frozen, keep
in-range content writes as they are, and replace the kexec
round-trip selftest with a non-kexec case.

Thanks again for the review,
Long Wei

=E5=9C=A8 2026/12/17 6:28, Pasha Tatashin =E5=86=99=E9=81=93:
> On 2026-12-14 14:37:14+08:00, longwei (I) wrote:
>> Hi Pasha,
>>
>> Thanks for the suggestion. I agree with the general direction: consist=
ently restricting what can be done to a preserved memfd would remove this=
 class of corner cases altogether, instead of chasing each of them indivi=
dually.
>>
>> Looking at the current tree, much of this is already in place: SHMEM_F=
_MAPPING_FROZEN (set at preserve, cleared at unpreserve or, across kexec,=
 at finish) already makes ftruncate, fallocate and writes past EOF fail w=
ith -EPERM while a memfd is preserved. So the remaining gaps are seals ad=
ded after preserve, and in-range writes / writable mappings.
>>
>> Before I start on an implementation, a few points to confirm:
>>
>> Should in-range writes and writable mappings also be blocked while pre=
served, or stay allowed? The folios are already captured at preserve, so =
later in-range writes would be carried over naturally; I want to know whe=
ther the intended invariant covers content as well, or only properties li=
ke size and seals.
>=20
> The invariant is about keeping the index-to-folio mapping and serialize=
d=20
> properties (size, seals) immutable while preserved, not freezing the=20
> contents. Workloads (e.g., VMs backed by memfd) preserve their memory=20
> while still running and need to keep reading and writing the existing=20
> folios right up until kexec (and after retrieve before finish). Since=20
> the folios are already preserved in place and marked dirty, content=20
> writes carry over naturally.
>=20
>>
>> Should F_ADD_SEALS on a preserved memfd return -EPERM for all seals? N=
ote that adding F_SEAL_WRITE already fails today with -EBUSY because pres=
erve holds references on the folios; if the frozen check comes first, tha=
t errno becomes -EPERM. I'd lean toward -EPERM for consistency with the o=
ther frozen-path failures, unless you prefer otherwise.
>=20
> Actually, -EBUSY is better than -EPERM for F_ADD_SEALS. On F_ADD_SEALS,=
=20
> -EPERM would signal a permanent condition.
>=20
>=20
>>
>> Since the restriction rides on the same frozen flag, it would also app=
ly after retrieve() until finish(), like the existing restrictions. I ass=
ume that interval is intended for seals too, and will make the selftest c=
over it; please confirm.
>=20
> Yes, that interval is intended too.
>=20
>>
>> For implementation I would put the check in memfd_add_seals() itself, =
keyed on the shmem frozen flag (generic shmem state, so no LUO internals =
leak into mm/memfd.c). Any preference against that?
>=20
> I would say, that's the right place.
>=20
> A small memfd_file_is_frozen() helper in mm/memfd.c (mirroring
> memfd_file_seals_ptr() and calling a shmem helper in
> include/linux/shmem_fs.h) keeps LUO internals out of mm/memfd.c.
>=20
>> Once the scope is clear, I'll replace the freeze-time re-sampling patc=
h with one that rejects these operations while preserved, and convert the=
 selftest to a non-kexec case in liveupdate.c as you suggested.
>>
>> I've also replied to Mike's review of the current patches separately a=
nd mentioned this direction.
>=20
> Sounds good, thanks!
>=20


