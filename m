Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54BC606A32F
	for <kexec@archiver.kernel.org>; Sat, 19 Dec 2026 10:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RhCJSiXa;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=exz+ra9F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m1F3wZr2pNq4AIcUBZkd1kXgTNu2Nuv1RKI7SEjGjmk=; b=RhCJSiXaQvJhAx
	TLQN3McK/V+iKpRgz9uSJgmi+7czdh9W2D7ZCXN+xlgQ5vIJbLJwETpMg6O4XEegcA7GV8x5Dz2ZG
	AtZZ1cR2pFLJQ0diQpoI0RRe1d1Xu2Hj+8CxpHGQgxe6416ApVHbfnKoaUqeTgklrB1uMK+EX7RrT
	xxQjHMBZ4V0xWZjOUrAEoivcHQE+C5VZgBHZxW4IDGGiT3J2PmdrzhC2JZtUWY3ZrzsNneX+FDcAl
	UV0WL0Lkq2gSLrONJRTo5gGB2v4kJo+GBS2zVFvYRewkphL2R2C+ZY4dyeAYXiiEr4Co8bsk4Axq4
	U0Cb4TF9ZJUw2Mwy2wZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xerf2-00000004aX5-225J;
	Sat, 19 Dec 2026 10:27:32 +0000
Received: from [113.46.200.218] (helo=canpmsgout03.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xerex-00000004aVI-0VTv
	for kexec@lists.infradead.org;
	Sat, 19 Dec 2026 10:27:29 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=m1F3wZr2pNq4AIcUBZkd1kXgTNu2Nuv1RKI7SEjGjmk=;
	b=exz+ra9FcfzacaA4ojGI1fwXfL0Pc4hl3OxIJ/KTqQ402cryvzgjVW+BEvMmNks9hx86foew6
	FLKFR6f+AwlBvODfzbeJLF9Mrfr93rQ5Aod0lago/MHTe7iZ+REUZBGp/CH7eiNunuj6/15Jx1b
	TDkj9kOfWMgZoMS1FxYEEzI=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4js0yj6zQQzpSwC;
	Sat, 19 Dec 2026 18:25:17 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 2AA6A40561;
	Sat, 19 Dec 2026 18:27:03 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 19 Dec
 2026 18:27:02 +0800
Message-ID: <8dce46b5-82a8-4d16-a75c-8be8452ecbac@huawei.com>
Date: Sat, 19 Dec 2026 18:27:01 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] mm/memfd: reject seal additions while the mapping
 is frozen
To: <sashiko-reviews@lists.linux.dev>, Hugh Dickins <hughd@google.com>, David
 Hildenbrand <david@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>, <hewenliang4@huawei.com>
References: <20261217113820.220143-1-longwei27@huawei.com>
 <20261217113820.220143-2-longwei27@huawei.com>
 <sashiko-outbox-277477@kernel.org>
From: Long Wei <longwei27@huawei.com>
In-Reply-To: <sashiko-outbox-277477@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_022727_607829_57010CCD 
X-CRM114-Status: GOOD (  14.53  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review. Agreed on both points:

- F_SEAL_SEAL is permanent, so its -EPERM must take precedence over the
  temporary -EBUSY from the frozen state.
- Re-adding an existing seal is a no-op and should not be rejected while
  frozen.

I'll send v4 shortly with:

- Frozen check moved below the F_SEAL_SEAL check.
- -EBUSY only when new seal bits are actually added:
  (seals & ~(*file_seals)) is non-zero.
- Selftest extended to cover the no-op and F_SEAL_SEAL precedence.

Updated check:

```c
if (*file_seals & F_SEAL_SEAL) {
	error =3D -EPERM;
	goto unlock;
}

if ((seals & ~(*file_seals)) && memfd_file_is_frozen(file)) {
	error =3D -EBUSY;
	goto unlock;
}

Thanks,
Long Wei

=E5=9C=A8 2026/12/18 19:41, sashiko-bot@kernel.org =E5=86=99=E9=81=93:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/memfd: frozen check in memfd_add_seals() overrides
>   F_SEAL_SEAL EPERM
> --
>=20
> commit 7e80d939233b6914985187b973f6373b90c78921
> Author: Long Wei <longwei27@huawei.com>
>=20
> mm/memfd: reject seal additions while the mapping is frozen
>=20
> This commit adds shmem_is_mapping_frozen() and makes memfd_add_seals()
> return -EBUSY when the shmem mapping is frozen, preventing seal additio=
ns
> between preserve() and unpreserve() or between retrieve() and finish().=

>=20
>> diff --git a/mm/memfd.c b/mm/memfd.c
>> index f9a01bacb2fd1..69e2cfd4ed697 100644
>> --- a/mm/memfd.c
>> +++ b/mm/memfd.c
>=20
> [ ... ]
>=20
>> @@ -292,6 +300,11 @@ int memfd_add_seals(struct file *file, unsigned i=
nt seals)
>> =20
>>  	inode_lock(inode);
>> =20
>> +	if (memfd_file_is_frozen(file)) {
>> +		error =3D -EBUSY;
>> +		goto unlock;
>> +	}
>> +
>>  	file_seals =3D memfd_file_seals_ptr(file);
>>  	if (!file_seals) {
>>  		error =3D -EINVAL;
>=20
> [Severity: Medium]
> Should memfd_file_is_frozen(file) be checked after (*file_seals &
> F_SEAL_SEAL) so permanent -EPERM errors are not overridden by -EBUSY?
>=20
> __shmem_get_inode() initializes info->seals to F_SEAL_SEAL, so a defaul=
t
> memfd created without MFD_ALLOW_SEALING permanently rejects new seals.
> Returning -EBUSY while it is frozen signals a temporary error even thou=
gh
> retrying after unfreeze will still fail with -EPERM.
>=20
> Checking before reading *file_seals also rejects idempotent calls that =
add
> no new seal bits, such as re-adding an already-present seal, with -EBUS=
Y
> instead of succeeding.
>=20
> Existing frozen checks such as shmem_setattr() evaluate permanent seal
> restrictions before SHMEM_F_MAPPING_FROZEN and skip the check on no-ops=
=2E
> Moving the frozen check after (*file_seals & F_SEAL_SEAL) and gating it=
 on
> new seal bits being added would preserve -EPERM precedence and no-op ca=
lls.
>=20


