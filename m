Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B32F606A322
	for <kexec@archiver.kernel.org>; Fri,  4 Dec 2026 23:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k25g3bHN;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZWJS9VOH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BU9jcQblcKB2wLI25o/UXrd5D8l9ELFkIu4EJD24G3A=; b=k25g3bHNuksm9J
	Tf1kCgIO3ujGX3i8pn4wQDMsUBmhEuAUoR3Ew3zr7bvx0rmAyzFYhqIF7wnwx3SybCaZp0S3syU8o
	fRYGvtOM6Wqw9HBhEJ504Gt9wIty50zbXuKppwfP59GUmvAIogErr7PwhYULci+qi3/xAZzdUHXz8
	PG5xS8h43RP10a+cGwy/53I1q+wSJ9fFar9tsv6/+iFFKiPnh8/FqknJSjfR4H8gr7nbRrQBSuaZz
	RGmp2FeNbO7UI16hTgz4n9F0WOVKmWuhWikUXlfT9WmrfRPQiwBC1wxCisAL6gzA5+T2+nS4R+hm/
	Fn0RFi53zgqhiGNANRvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcYv-00000001js6-1vy7;
	Fri, 04 Dec 2026 23:19:33 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcYh-00000001jrV-0G0E
	for kexec@lists.infradead.org;
	Fri, 04 Dec 2026 23:19:21 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f037bc348dso10837835ad.0
        for <kexec@lists.infradead.org>; Fri, 04 Dec 2026 15:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796426358; x=1797031158; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BU9jcQblcKB2wLI25o/UXrd5D8l9ELFkIu4EJD24G3A=;
        b=ZWJS9VOHuLStCy14B5KlXU/5HEbpz4Seeeab+1Z2vsEsf+G73AEDgCimSAKWBDBukK
         7w5GnyLKxBrBRYmdq3Tr5aG6TBWOOnhrS90Iygca2XATWE+3fyizfjK0dyyyQ/kAiHOx
         a0PT0i+JZYSQxkcy3/aOEcBj+kExLbMxuZ46U1Q+Ldt5bvt4s1+HnRWJh141HqghiJG2
         XxqQkRaQ70Itar+XjPicbPEmAb64zmI6mFD4jZeI815LNuu7mrweCufRtVi62E04Pl9T
         M4am45600eabkbQDMR568WYjTWxj89nkIV+jJ8Qm4q/MPs7r1xYGj+iIqUCPrnQKcmMi
         pFRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426358; x=1797031158;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BU9jcQblcKB2wLI25o/UXrd5D8l9ELFkIu4EJD24G3A=;
        b=vkxOWiL+uv6h8C4J42YSLPshKJufmbR7H+GQ689ql2Mt+2/3qoSDp2RT7pu8UZRJ2K
         Au0QVBFiOiBF9fpV7mwdgF/VZBVKhIoU/x1A54psjj4uaZKRxE6jKpXrvw43dYobJQ9v
         C5/FCz5VVmvRc3T+4UDj5HLXe8esYNGARAK+Ickc+gCRVBNj+fWxw+4JMQiK4d6uIkSf
         Fyh6A0Gy3Fq1Sxi9gHrlfXxunO1Rsr0UMmUdZUqzozSCCl3S4TUSndlPSDC/qO36Gq+o
         rwOGh/iLpTK2DPneXeqLRK55l96J5fgm5KNYiaE12Cd7dzXM2h/LTSbEhLftVPE9wmKQ
         +e2g==
X-Gm-Message-State: AB4q+uHDgDN2UYsjvERCjDJYZ97dkPbHUa6UjSFL0tA9gso2KA2nDiPY
	FJMDfqH+cm/g1v0Lk9qvSg2o10yFCnPAxg+TdKmOe+/KbeQ7tlKa7o9yBQRbNx59EA==
X-Gm-Gg: AZFdTZeENE2waDAyKaTm5egpaal4VEpmnPW0G5iTpO1PcNVPdqioXbVazz1WRUjPwh6
	ScI7AJR8iyNxFEf0I/QsvG8EiEpbbkTDwJePdC1xD3pDF+6yIPib9Qe5msQRaO1MpbnhTb9qTp+
	26QEmN3u6LDPX1zq7nxxFioKG03uNKTcOxqbVWQ7BQiD62N859spg2qhhMyIz3zDeINVRcGSSgh
	oykjUWC6x5EkqJTFpLAH1ziI0boBbDw+ZdS6lx2dyveUGFDUpG6WgyGDws6s4DYKBUi2GIAP4Ng
	5meLxdXdwFPvX0jUEDLkWJJg0ADMMQEYkLnkkIuV7osK7p9IUW4YQVc6sa0pUK5MT+tRi/YEQdO
	ByKaXU4cjGzGrd4EGvoGjqB/aqRaXDwjRUzQMS3EKt3NkokBo2EDH6XE8rECdtE2zImrnKhQjEx
	DPVqX+Yblxw7vYLfyt5JInPYqPwN5eHZp4LlS3wVQN5fUPyEEqI8235WC3/FpiiOuJMSHwjmwNu
	wws4Ft/tIDewbOVoCsWmKZgwNAB570jk199Pw6rA0n3xbE1FOpBPDsfUEnmXwEDO4MR/MgXOo9n
	YW3CU8bp4lhWzOQKGs/L/JItvYTwyxGCZxqL5GA/18i+6Ox0HrE/ukfN9zQbtk5M
X-Received: by 2002:a17:903:9cf:b0:2ef:dc24:c71f with SMTP id d9443c01a7336-2f1ba22acfcmr32820355ad.56.1796426357407;
        Fri, 04 Dec 2026 15:19:17 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm19387825ad.46.2026.12.04.15.19.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:19:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 15:19:16 -0800
Message-Id: <DNCBZV1ZN5K6.1MC04V06PFBJV@google.com>
Cc: <kexec@lists.infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-pci@vger.kernel.org>, <linuxppc-dev@lists.ozlabs.org>, "Alexander
 Graf" <graf@amazon.com>, "Alex Williamson" <alex@shazbot.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke" <jrhilke@google.com>,
 "Mahesh J Salgaonkar" <mahesh@linux.ibm.com>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Vipin Sharma"
 <vipinsh@google.com>
Subject: Re: [PATCH v2 02/17] PCI: Add an offset-indexed store for saved
 capability registers
From: "David Matlack" <dmatlack@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-3-dmatlack@google.com> <axKvTxQBpof4aS5u@wunner.de>
In-Reply-To: <axKvTxQBpof4aS5u@wunner.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_151919_122362_571C694A 
X-CRM114-Status: GOOD (  26.14  )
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 4:17 AM PST, Lukas Wunner wrote:
> On Fri, Nov 06, 2026 at 12:42:03AM +0000, David Matlack wrote:
>> Embed the bitmap in struct pci_dev rather than allocating it. Every
>> device needs one during enumeration, so allocating it separately saves
>> nothing and only adds a failure path that every caller has to tolerate.
>> The values remain the one allocation, since their number is not known
>> until enumeration is complete.
>
> Pardon for being dense, but I don't understand the last sentence
> in that paragraph at all.

Oof, that sentence is terrible :)

I meant to say that the memory that holds the saved capability register
values in the store is still dynamically allocated, since the amount of
memory needed isn't known until pci_init_capabilities().

>> +++ b/include/linux/pci.h
>> @@ -334,6 +334,35 @@ struct pci_vpd {
>>  	u8		cap;
>>  };
>> =20
>> +/*
>> + * Reservations are tracked for the largest configuration space a devic=
e can
>> + * have, since quirks can still change pci_dev.cfg_size after the devic=
e has
>> + * been enumerated.
>> + */
>> +#define PCI_CFG_SPACE_EXP_DWORDS	(PCI_CFG_SPACE_EXP_SIZE / sizeof(u32))
> [...]
>> +	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
>> +};
>> +
>>  struct irq_affinity;
>>  struct pcie_bwctrl_data;
>>  struct pcie_link_state;
>> @@ -521,6 +550,7 @@ struct pci_dev {
>>  	spinlock_t	pcie_cap_lock;		/* Protects RMW ops in capability accessors=
 */
>>  	u32		saved_config_space[16]; /* Config space saved at suspend time */
>>  	struct hlist_head saved_cap_space;
>> +	struct pci_saved_caps saved_caps; /* Saved capability registers */
>
> A few thoughts:
>
> * The first 64 bytes of config space (the Type 0 or Type 1 Configuration
>   Space Header) are already stored in saved_config_space[].
>   Yet saved_caps allocates bits for those dwords.  It would be nice
>   to replace saved_config_space[] with the new store for consistency
>   and to avoid wasting those bits in saved_caps.

Agreed, I'll do that in v3. And I'll keep it embedded so that it's
guaranteed to exist like today.

Since the store will no longer hold only capability registers, I'll also
rename it, e.g.  to struct pci_saved_config and saved-config.c.

> * Conventional PCI and PCI-X Mode 1 devices only have 256 bytes of
>   config space.  Can we somehow avoid allocating the extra
>   (4096 - 256) / 4 =3D 960 bits =3D 120 bytes?  Or do you think that's
>   not worth it?  If you think it's not worth it, maybe document that
>   design decision in the commit message?

Yes, I think we can. Looking at it again, the comment above is wrong:
the quirks that change cfg_size are all early or header fixups, which run
before pci_init_capabilities(). So in v3 I'll allocate the bitmap there,
sized by cfg_size, instead of embedding it in struct pci_dev. If the
allocation fails, the device just ends up with no saved capability
state, the same as when allocating the values fails today, and the
header is still saved since it stays embedded.

