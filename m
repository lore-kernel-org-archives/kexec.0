Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DF1606A32D
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 06:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1lBRKFdV;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=K5AUe8yi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n8MyzmpLACFrL0wySi1HZQgKnl46c7g+Y6CS5qmImzc=; b=1lBRKFdVraQOsp
	CNWkWdhFoO3kE60H2mp1301+z4sK8w8w8pE4rVFTm44KOd5Ro6WazyXMuNeRRp4LY2RaDYlPiAUDs
	csRE8fyK4+nHAwnkbF9N38ygG9qws7vugiOF3DksFYVTkMZeCdn/J++FcGsw9JrVCfl99CklYHtNe
	ohQwhHbtoJ+f77Jn3MXOPtICqO4pMJmxDZ1cc7hdwdFD9Atxlrzt103ayJ1Ot+qr80SnRqSGQMTad
	mwiKvnb+atBwyVvFTKWIAxIgR6W//cEggWvbaRQ1hxi2utmfcBLuF4bk+cL7xM1jWjTYC+FGw7M4D
	2BdHMuG7YVOWnxVKrWgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczgw-00000006M0P-2KT4;
	Mon, 14 Dec 2026 06:37:46 +0000
Received: from canpmsgout02.his.huawei.com ([113.46.200.217])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczgq-00000006Lxg-2q9N
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 06:37:44 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=n8MyzmpLACFrL0wySi1HZQgKnl46c7g+Y6CS5qmImzc=;
	b=K5AUe8yin3bnbbt0vT+tQuVyVrvZVSa3udj+i0TdeZyJk6WJF++o3kvaXSOwz6BMbf7nBgJCG
	TbVJVqlEfiuP1ZIMchHBWbwTmONsGNKgOWQdJd3Iwq3ThEHFaid2diqK+cqbD5jg6IptLJzD+ZW
	vYYpuYxd/hq0W7QDu9aoZD4=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jnr6N6FSnzcb1f;
	Mon, 14 Dec 2026 14:35:56 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 31E04202E6;
	Mon, 14 Dec 2026 14:37:37 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 14:37:36 +0800
Message-ID: <268789a4-4305-445a-991f-33c36ec09c1f@huawei.com>
Date: Mon, 14 Dec 2026 14:37:35 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] mm: memfd_luo: pick up seals added after preserve
 at freeze
To: Mike Rapoport <rppt@kernel.org>
CC: <pasha.tatashin@soleen.com>, <pratyush@kernel.org>, <shuah@kernel.org>,
	<akpm@linux-foundation.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <20261130023247.2728481-2-longwei27@huawei.com>
 <179716038181.3624414.4279812146678345240.b4-review@b4>
From: "longwei (I)" <longwei27@huawei.com>
In-Reply-To: <179716038181.3624414.4279812146678345240.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_223742_978134_EC220FDF 
X-CRM114-Status: GOOD (  36.72  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Thanks for the review. I agree with your points below and will address th=
em if we keep the freeze-time re-sampling approach.

However, Pasha suggested a different direction: disallow altering a memfd=
 (including F_ADD_SEALS) once it is preserved, which would make the freez=
e-time re-sampling unnecessary and remove this class of corner cases alto=
gether. I've replied to him separately to clarify the exact scope and err=
no. If we go that way, this patch would be replaced, and the points below=
 about the freeze path would no longer apply. I'll wait for your and Pash=
a's input before respinning.

=E5=9C=A8 2026/12/13 19:13, Mike Rapoport =E5=86=99=E9=81=93:
> Hi,
>=20
>> A seal added to a memfd after the memfd was preserved with a
>> liveupdate session is accepted without any error, but once the kexec
>> handover is over the retrieved memfd no longer has it: the change
>> silently disappears instead of being rejected.
>>
>> memfd_luo_preserve() snapshots the file seals into the serialized
>> state, but userspace may keep operating on the memfd until the
>> handover, by design, so the preserve-time snapshot is naturally
>> incomplete: a seal can be added at any point in the window between
>> preserve() and kexec.  memfd_luo_freeze() only re-read the file
>> position and retrieve() replays the frozen snapshot, so those window
>> changes were never picked up.  Freeze is the last point before kexec
>> where they can still be sampled; there is no second chance after it.
>>
>> Re-read the seals at freeze time, mirroring the file position
>> handling: freeze is the final snapshot point and changes made after
>> it are not preserved.  The new seal set is only revalidated when it
>> actually diverged from the preserve-time snapshot, and the validation
>> must fail here rather than at retrieve(): while the old kernel is
>> still in control the live update can still be aborted, but after the
>> handover a seal that memfd_luo_retrieve() cannot replay would already
>> be past the point of no return.
>>
>> Fixes: 8a552d68a86e ("mm: memfd_luo: preserve file seals")
>> Signed-off-by: Long Wei <longwei27@huawei.com>
>> ---
>>  mm/memfd_luo.c | 27 +++++++++++++++++++++++++--
>>  1 file changed, 25 insertions(+), 2 deletions(-)
>>
>> diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
>> index 6b68220275ebe..08524125475e2 100644
>> --- a/mm/memfd_luo.c
>> +++ b/mm/memfd_luo.c
>> @@ -54,6 +54,9 @@
>>   *   File seals set on the memfd are preserved and re-applied on rest=
ore.
>>   *   Only seals known to this LUO version (see ``MEMFD_LUO_ALL_SEALS`=
`) may
>>   *   be present; preservation fails with ``-EOPNOTSUPP`` otherwise.
>> + *   Seals added after preserve are picked up when the file is frozen=
 for
>> + *   kexec. Freeze is the final snapshot point: like the file positio=
n,
>> + *   changes made after it are not preserved.
>=20
> This is not true for every seal. memfd_luo_preserve_folios() pins all t=
he
> folios of a non-empty file with memfd_pin_folios(). With those pins hel=
d,
> F_ADD_SEALS(F_SEAL_WRITE) goes through memfd_wait_for_pins(), finds the=

> extra references and fails with -EBUSY after its timeout. The same appl=
ies
> to F_SEAL_EXEC on a file with exec bits set, because there it implies
> F_SEAL_WRITE.
>=20
> This behaviour predates this patch, but since the text now describes wh=
at
> happens to seals added after preserve, it should say that F_SEAL_WRITE
> cannot be added to a preserved non-empty memfd, so that users are not
> surprised by -EBUSY.
>=20

Agreed. I'll extend the documentation to state that F_SEAL_WRITE cannot b=
e
added to a preserved non-empty memfd and returns -EBUSY, and mention that=

F_SEAL_EXEC implies F_SEAL_WRITE when exec bits are set.

>>   *
>>   * Non-Preserved Properties
>>   * =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>> @@ -322,7 +325,9 @@ static int memfd_luo_preserve(struct liveupdate_fi=
le_op_args *args)
>> =20
>>  static int memfd_luo_freeze(struct liveupdate_file_op_args *args)
>>  {
>> +	struct inode *inode =3D file_inode(args->file);
>>  	struct memfd_luo_ser *ser;
>> +	int seals;
>> =20
>>  	if (WARN_ON_ONCE(!args->serialized_data))
>>  		return -EINVAL;
>> @@ -330,10 +335,28 @@ static int memfd_luo_freeze(struct liveupdate_fi=
le_op_args *args)
>>  	ser =3D phys_to_virt(args->serialized_data);
>> =20
>>  	/*
>> -	 * The pos might have changed since prepare. Everything else stays t=
he
>> -	 * same.
>> +	 * F_ADD_SEALS takes inode_lock, so sample the seals under the same
>> +	 * lock to get a consistent final value.  f_pos is sampled here unde=
r
>> +	 * the same inode_lock as preserve did; freeze is the last snapshot
>> +	 * point for both.
>=20
> The inode_lock does not serialize f_pos. f_pos is protected by
> f_pos_lock, which callers take through fdget_pos(), and lseek()/read()/=

> write() on the memfd can update it while freeze holds inode_lock.
> Sampling f_pos here is fine as a snapshot, but the comment suggests tha=
t
> the lock makes it consistent, and it does not.
>=20
> I'd keep the comment about the seals only and keep the ser->pos update
> outside the locked section, as it was before.
>=20

Agreed. I'll keep the comment about the seals only and move the ser->pos
update outside the locked section, as it was before.

>>  	 */
>> +	inode_lock(inode);
>> +	seals =3D memfd_get_seals(args->file);
>> +	if (seals < 0) {
>> +		inode_unlock(inode);
>> +		return seals;
>> +	}
>> +
>> +	if (seals !=3D ser->seals) {
>> +		if (seals & ~MEMFD_LUO_ALL_SEALS) {
>> +			inode_unlock(inode);
>> +			return -EOPNOTSUPP;
>> +		}
>> +		ser->seals =3D seals;
>> +	}
>=20
> memfd_get_seals() cannot fail here. It only fails if the file is not
> shmem or hugetlbfs, and the same call already succeeded in
> memfd_luo_preserve() for the same file.
>=20
> The MEMFD_LUO_ALL_SEALS check also cannot trigger right now:
> memfd_add_seals() rejects anything outside F_ALL_SEALS with -EINVAL, an=
d
> F_ALL_SEALS is identical to MEMFD_LUO_ALL_SEALS. It is only useful if a=

> new seal is added to F_ALL_SEALS without updating memfd-v2, so it does
> make sense to keep it for symmetry with preserve. But the commit messag=
e
> presents it as a necessary abort point, and it should say instead that =
it
> guards against future seals.
>=20
> Because seals are only ever added, the "seals !=3D ser->seals" conditio=
n
> adds nothing. This would be enough:
>=20
> 	seals =3D memfd_get_seals(args->file);
> 	if (seals & ~MEMFD_LUO_ALL_SEALS)
> 		return -EOPNOTSUPP;
> 	ser->seals =3D seals;
>=20
> with a negative return value handled the same way if you want to keep t=
he
> error check.
>=20

Agreed on all three. I'll drop the memfd_get_seals() error check, keep th=
e
MEMFD_LUO_ALL_SEALS check for symmetry with preserve and reword the commi=
t
message to say it guards against future seals rather than presenting it a=
s
a necessary abort point, and drop the "seals !=3D ser->seals" condition s=
o
ser->seals is updated unconditionally.

Thanks,
Long Wei


