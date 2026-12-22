Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F969606A33D
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 21:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k5Jz5Juo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RmNaAYjG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To
	:From:Subject:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IiBw146NYF5A/sYndjtuh7OLHGL4N5zbyosLo3PhPvQ=; b=k5Jz5Juo8R5ENP
	0FHr8MNdQSWprwaKzS+0W9zZjEduSWG/rBBHGYLbdCB6y2fS/+pUXckUEjAjGKCVE1sZwemYpW1ju
	kcHJb/neAl9pGzRXNw8PROFae6ve5LPFqou1MlDrq3PSPB6eIjDWdRjrj+J2BuRW8f/ClE1kp/K32
	E8FlCss1UKn8Lz9kWVzxpMO4sOwhnmc/HoWDXuJJnidFAeN0bFwsJtPI2J/dz9eWzoNMUz4S+VZSK
	zzRV5sGkcheaHDgTqFzhGn7DwRw4vUISCmtTa4SnzJXz94HFyoukkM0erwOjfoCn7071hk9V03ffD
	k+bGuwofPuZUG6MVa8ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7RI-0000000BcMP-3zz3;
	Tue, 22 Dec 2026 21:30:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7RH-0000000BcLW-1khu
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 21:30:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 639CF62390;
	Tue, 22 Dec 2026 21:30:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ED581F000DE;
	Tue, 22 Dec 2026 21:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975030;
	bh=IiBw146NYF5A/sYndjtuh7OLHGL4N5zbyosLo3PhPvQ=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=RmNaAYjG0DdV98DKCnoezp8lpC00n0D+BEl7OK5JMV8nAZfzS/ZT39jMD1ziTISqL
	 S1CEhm8kfjLu/BIkZg2S/wmGS/dFhoDpngxw7iHufWNCzSrlRZfgeJjoZ7j/ozswjU
	 OIpBNkXZdUnJKCv2okLXQpfKCZ+eby7pfjoNuRehnD7kdLvYpfFO4Yu94ILtclFp9t
	 tNMlVjZ7+lxvE/yqcHU2O81Z7TbgDs5PDrQ+KWhssjs2fXmKUlwoiITuIl4kMAiUge
	 LDahS0WAJAYzfKxcFBHVWsDdrYrLjApV+H65rrfqDHQHQ28ewCu+W9h37ux8Pv7aNh
	 oz7cS0qXWQ0xw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:30:28 -0500
Message-Id: <DNRKYDBPCVG6.1W9VF79I81BZ4@kernel.org>
Subject: Re: [PATCH v6 4/7] liveupdate: luo_flb: serialize outgoing FLBs
 incrementally
From: "Pasha Tatashin" <tatashin@kernel.org>
To: "Mike Rapoport" <rppt@kernel.org>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>
Cc: <linux-kselftest@vger.kernel.org>, <shuah@kernel.org>,
 <skhan@linuxfoundation.org>, <linux-doc@vger.kernel.org>,
 <vipinsh@google.com>, <linux-kernel@vger.kernel.org>, <corbet@lwn.net>,
 <linux-api@vger.kernel.org>, <dmatlack@google.com>,
 <kexec@lists.infradead.org>, <pratyush@kernel.org>,
 <rdunlap@infradead.org>, <graf@amazon.com>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261118212845.2855249-1-pasha.tatashin@soleen.com>
 <20261118212845.2855249-5-pasha.tatashin@soleen.com>
 <179508622989.425130.18199233960609980187.b4-review@b4>
In-Reply-To: <179508622989.425130.18199233960609980187.b4-review@b4>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Nov 19, 2026 at 6:03 AM EST, Mike Rapoport wrote:
> Hi,
>
>> Currently, outgoing FLB metadata is written in a single pass by
>> luo_flb_serialize() during liveupdate_reboot(). When sessions are
>> serialized ahead of reboot, any FLBs their files depend on must also
>> be serialized at that time so the outgoing KHO state stays consistent.
>>=20
>> Serialize each file's FLB dependencies from luo_session_serialize_one(),
>> appending new FLB entries or incrementing the serialized file count in
>> place. Since every serialized session now updates its FLBs as it is
>> serialized, drop the separate luo_flb_serialize() pass from
>> liveupdate_reboot().
>>=20
>> Because serialized sessions never unpreserve their files, FLB
>> serialization is one-way: once an FLB is serialized, its .unpreserve()
>> callback will not run and its root handle from .preserve() remains
>> fixed for the rest of the boot.
>>=20
>> Signed-off-by: Pasha Tatashin <pasha.tatashin@soleen.com>
>> ---
>>  kernel/liveupdate/luo_core.c     |  10 +--
>>  kernel/liveupdate/luo_file.c     |  15 +++++
>>  kernel/liveupdate/luo_flb.c      | 102 ++++++++++++++++++++-----------
>>  kernel/liveupdate/luo_internal.h |   3 +-
>>  kernel/liveupdate/luo_session.c  |   2 +
>>  5 files changed, 85 insertions(+), 47 deletions(-)
>>
>> diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
>> index 1b2bda22902d2..9fef5161a1f3d 100644
>> --- a/kernel/liveupdate/luo_core.c
>> +++ b/kernel/liveupdate/luo_core.c
>> @@ -219,18 +219,10 @@ late_initcall(luo_late_startup);
>>   */
>>  int liveupdate_reboot(void)
>>  {
>> -	int err;
>> -
>>  	if (!liveupdate_enabled())
>>  		return 0;
>> =20
>> -	err =3D luo_session_serialize();
>> -	if (err)
>> -		return err;
>> -
>> -	luo_flb_serialize();
>> -
>> -	return 0;
>> +	return luo_session_serialize();
>>  }
>> =20
>>  /**
>> diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
>> index 988eb313a135f..cdd3c466e5ac3 100644
>> --- a/kernel/liveupdate/luo_file.c
>> +++ b/kernel/liveupdate/luo_file.c
>> @@ -380,6 +380,21 @@ void luo_file_unpreserve_files(struct luo_file_set =
*file_set)
>>  	kho_block_set_destroy(&file_set->block_set);
>>  }
>> =20
>> +/**
>> + * luo_file_serialize_flbs - Serialize FLBs for all preserved files in =
a file_set.
>> + * @file_set: The file_set being serialized.
>> + *
>> + * Iterates through all preserved files in @file_set and serializes the=
ir
>> + * associated FLB metadata into the outgoing KHO FLB array.
>> + */
>> +void luo_file_serialize_flbs(struct luo_file_set *file_set)
>> +{
>> +	struct luo_file *luo_file;
>> +
>> +	list_for_each_entry(luo_file, &file_set->files_list, list)
>> +		luo_flb_file_serialize(luo_file->fh);
>> +}
>> +
>>  static int luo_file_freeze_one(struct luo_file_set *file_set,
>>  			       struct luo_file *luo_file)
>>  {
>> diff --git a/kernel/liveupdate/luo_flb.c b/kernel/liveupdate/luo_flb.c
>> index cd715a7c1d992..4ac534171d423 100644
>> --- a/kernel/liveupdate/luo_flb.c
>> +++ b/kernel/liveupdate/luo_flb.c
>> @@ -34,6 +34,12 @@
>>   * This reference-counted approach ensures that shared state is saved e=
xactly
>>   * once and restored exactly once, regardless of how many files depend =
on it,
>>   * and that its lifecycle is correctly managed across the kexec transit=
ion.
>> + *
>> + * Serialization: Outgoing FLB metadata is serialized into the KHO FLB =
array
>> + * incrementally as sessions are serialized. Once serialized, the FLB's
>> + * .unpreserve() callback is never invoked and its root KHO handle from
>> + * .preserve() remains fixed, while later sessions may still update per=
-FD
>> + * state in the shared live object under the FLB handler's own locking.
>>   */
>> =20
>>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>> @@ -72,6 +78,13 @@ static struct luo_flb_global luo_flb_global =3D {
>>  	.list =3D LIST_HEAD_INIT(luo_flb_global.list),
>>  };
>> =20
>> +/*
>> + * Serializes updates to luo_flb_global.outgoing.header_ser and .ser[].
>> + * Lock hierarchy:
>> + *   luo_register_rwlock -> private->outgoing.lock -> luo_flb_ser_lock
>> + */
>> +static DEFINE_MUTEX(luo_flb_ser_lock);
>
> Why is this needed? luo_flb_file_serialize() is called only from
> luo_session_serialize_one() and that runs with sh->rwsem held for write, =
so
> all the writers to the outgoing FLB block set are already serialized.

You are right, luo_flb_ser_lock is redundant. Both the explicit COMMIT=20
and reboot paths hold sh->rwsem for write when serializing FLBs

>
> I'd drop the mutex and add lockdep_assert_held_write() for the outer lock=
,
> or at least mention sh->rwsem in the lock hierarchy comment above.
> Currently it lists only the inner part of the hierarchy, which is confusi=
ng.

I will do both in v7: drop the mutex, add a lockdep assertion for the=20
outgoing session rwsem, and document the full lock hierarchy.

--=20
Pasha

